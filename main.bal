import ballerina/http;

listener http:Listener httpDefaultListener = http:getDefaultListener();

service /Gettoken on httpDefaultListener {
    resource function get products/[string id]() returns json|error {
        json product = check httpClient->get(string `/products/${id}`);
        return product;
    }
}
