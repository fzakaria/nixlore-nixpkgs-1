From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: pyopenssl >= 24.3.0 not supported
Date: Wed, 16 Apr 2025 07:05:16 +0000
Message-ID: <379291.c2808598805@nixpkgs.nixlore.dev>
In-Reply-To: <379291@nixpkgs.nixlore.dev>
References: <379291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379291#issuecomment-2808598805
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
***************************** WARNING *****************************
*** You are running gsutil with debug output enabled.
*** Be aware that debug output includes authentication credentials.
*** Make sure to remove the value of the Authorization header for
*** each HTTP request printed to the console prior to posting to
*** a public medium such as a forum post or Stack Overflow.
***************************** WARNING *****************************
gsutil version: 5.33
checksum: a14ca3e8ec65ae319c73f235121faa19 (!= c1441eab7ca94a134090e58f578e2e80)
boto version: 2.49.0
python version: 3.12.9 (main, Feb  4 2025, 14:38:38) [GCC 14.2.1 20250322]
OS: Linux 6.14.1
multiprocessing available: True
using cloud sdk: True
pass cloud sdk credentials to gsutil: True
config path(s): XXX
gsutil path: /nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/bin/gsutil
compiled crcmod: True
installed via package manager: False
editable install: False
shim enabled: False
Command being run: /nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gsutil -d ls gs://repo
config: [('working_dir', '/mnt/pyami'), ('debug', '0'), ('https_validate_certificates', 'true')]
DEBUG 0416 09:00:06.540414 multiprocess_file_storage.py] Read credential file
DEBUG 0416 09:00:06.540663 multiprocess_file_storage.py] Read credential file
INFO 0416 09:00:06.541624 base_api.py] Calling method storage.objects.list with StorageObjectsListRequest: <StorageObjectsListRequest
 bucket: 'repo'
 delimiter: '/'
 maxResults: 1000
 projection: ProjectionValueValuesEnum(noAcl, 1)
 versions: False>
INFO 0416 09:00:06.542301 base_api.py] Making http GET to https://storage.googleapis.com/storage/v1/b/repo/o?alt=json&fields=items%2Fname%2Cprefixes%2CnextPageToken&delimiter=%2F&maxResults=1000&projection=noAcl&versions=False
INFO 0416 09:00:06.542552 base_api.py] Headers: {'accept': 'application/json',
 'accept-encoding': 'gzip, deflate',
 'content-length': '0',
 'user-agent': 'apitools Python/3.12.9 gsutil/5.33 (linux) analytics/disabled '
               'interactive/True command/ls google-cloud-sdk/515.0.0'}
INFO 0416 09:00:06.542889 base_api.py] Body: (none)
INFO 0416 09:00:06.542974 transport.py] Attempting refresh to obtain initial access_token
DEBUG 0416 09:00:06.543180 multiprocess_file_storage.py] Read credential file
DEBUG 0416 09:00:06.543269 multiprocess_file_storage.py] Read credential file
DEBUG: Exception stack trace:
    Traceback (most recent call last):
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/__main__.py", line 633, in _RunNamedCommandAndHandleExceptions
        return command_runner.RunNamedCommand(command_name,
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/command_runner.py", line 409, in RunNamedCommand
        return_code = command_inst.RunCommand()
                      ^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/commands/ls.py", line 706, in RunCommand
        listing_helper.ExpandUrlAndPrint(storage_url))
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/utils/ls_helper.py", line 371, in ExpandUrlAndPrint
        return self._RecurseExpandUrlAndPrint(url.url_string,
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/utils/ls_helper.py", line 446, in _RecurseExpandUrlAndPrint
        for blr in self._iterator_func(
                   ^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/wildcard_iterator.py", line 538, in IterAll
        for blr in self.__iter__(bucket_listing_fields=bucket_listing_fields,
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/wildcard_iterator.py", line 168, in __iter__
        for obj_or_prefix in self.gsutil_api.ListObjects(
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/gcs_json_api.py", line 818, in ListObjects
        object_list = self.api_client.objects.List(apitools_request,
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/third_party/storage_apitools/storage_v1_client.py", line 1207, in List
        return self._RunMethod(
               ^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/third_party/apitools/apitools/base/py/base_api.py", line 744, in _RunMethod
        http_response = http_wrapper.MakeRequest(
                        ^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/third_party/apitools/apitools/base/py/http_wrapper.py", line 359, in MakeRequest
        retry_func(ExceptionRetryArgs(http, http_request, e, retry,
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/utils/retry_util.py", line 65, in WarnAfterManyRetriesHandler
        http_wrapper.HandleExceptionsAndRebuildHttpConnections(retry_args)
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/third_party/apitools/apitools/base/py/http_wrapper.py", line 304, in HandleExceptionsAndRebuildHttpConnections
        raise retry_args.exc
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/third_party/apitools/apitools/base/py/http_wrapper.py", line 348, in MakeRequest
        return _MakeRequestNoRetry(
               ^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/third_party/apitools/apitools/base/py/http_wrapper.py", line 397, in _MakeRequestNoRetry
        info, content = http.request(
                        ^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/vendored/oauth2client/oauth2client/transport.py", line 159, in new_request
        credentials._refresh(orig_request_method)
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/vendored/oauth2client/oauth2client/client.py", line 761, in _refresh
        self._do_refresh_request(http)
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/vendored/oauth2client/oauth2client/client.py", line 774, in _do_refresh_request
        body = self._generate_refresh_request_body()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/vendored/oauth2client/oauth2client/client.py", line 1484, in _generate_refresh_request_body
        assertion = self._generate_assertion()
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/vendored/oauth2client/oauth2client/service_account.py", line 384, in _generate_assertion
        return crypt.make_signed_jwt(self._signer, payload,
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/vendored/oauth2client/oauth2client/crypt.py", line 97, in make_signed_jwt
        signature = signer.sign(signing_input)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/dr68c4kjavmg8kyyshsnd8qw905gf71z-google-cloud-sdk-515.0.0/google-cloud-sdk/platform/gsutil/gslib/vendored/oauth2client/oauth2client/_openssl_crypt.py", line 97, in sign
        return crypto.sign(self._key, message, 'sha256')
               ^^^^^^^^^^^
      File "/nix/store/7g0g5x5ph08pvmx3pdjsfk0i2zj8wbqc-python3-3.12.9-env/lib/python3.12/site-packages/cryptography/utils.py", line 68, in __getattr__
        obj = getattr(self._module, attr)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^
    AttributeError: module 'OpenSSL.crypto' has no attribute 'sign'
    
module 'OpenSSL.crypto' has no attribute 'sign'
```
@dotlambda yes it uses vendored `oauth2client`
