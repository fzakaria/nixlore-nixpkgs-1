From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: s3ql
Date: Sun, 11 May 2025 05:49:34 +0000
Message-ID: <406074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406074
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix-shell -p s3ql`

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/296769462

### Relevant log output
```console
============================= test session starts ==============================
platform linux -- Python 3.12.10, pytest-8.3.5, pluggy-1.5.0 -- /nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/bin/python3.12
cachedir: .pytest_cache
rootdir: /build/source/tests
configfile: pytest.ini
plugins: trio-0.8.0
collected 398 items                                                            

tests/t0_http.py::test_connect_ssl SKIPPED (no internet access avail...) [  0%]
tests/t0_http.py::test_invalid_ssl SKIPPED (no internet access avail...) [  0%]
tests/t0_http.py::test_dns_one SKIPPED (no internet access available)    [  0%]
tests/t0_http.py::test_dns_two PASSED                                    [  1%]
tests/t0_http.py::test_http_proxy[plain-None] PASSED                     [  1%]
tests/t0_http.py::test_http_proxy[plain-8080] PASSED                     [  1%]
tests/t0_http.py::test_connect_proxy[plain-None] PASSED                  [  1%]
tests/t0_http.py::test_connect_proxy[plain-8080] PASSED                  [  2%]
tests/t0_http.py::test_get_pipeline[plain] PASSED                        [  2%]
tests/t0_http.py::test_blocking_send[plain] PASSED                       [  2%]
tests/t0_http.py::test_blocking_read[plain] PASSED                       [  2%]
tests/t0_http.py::test_discard[plain] PASSED                             [  3%]
tests/t0_http.py::test_discard_chunked[plain] PASSED                     [  3%]
tests/t0_http.py::test_read_text[plain] PASSED                           [  3%]
tests/t0_http.py::test_read_text2[plain] PASSED                          [  3%]
tests/t0_http.py::test_read_text3[plain] PASSED                          [  4%]
tests/t0_http.py::test_read_identity[plain] PASSED                       [  4%]
tests/t0_http.py::test_conn_close_1[plain] PASSED                        [  4%]
tests/t0_http.py::test_conn_close_2[plain] PASSED                        [  4%]
tests/t0_http.py::test_conn_close_3[plain] PASSED                        [  5%]
tests/t0_http.py::test_conn_close_4[plain] PASSED                        [  5%]
tests/t0_http.py::test_conn_close_5[plain] PASSED                        [  5%]
tests/t0_http.py::test_exhaust_buffer[plain] PASSED                      [  5%]
tests/t0_http.py::test_full_buffer[plain] PASSED                         [  6%]
tests/t0_http.py::test_read_chunked[plain] PASSED                        [  6%]
tests/t0_http.py::test_read_chunked2[plain] PASSED                       [  6%]
tests/t0_http.py::test_double_read[plain] PASSED                         [  6%]
tests/t0_http.py::test_read_raw[plain] PASSED                            [  7%]
tests/t0_http.py::test_missing_content_length[plain] PASSED              [  7%]
tests/t0_http.py::test_abort_read[plain] PASSED                          [  7%]
tests/t0_http.py::test_abort_write[plain] PASSED                         [  7%]
tests/t0_http.py::test_write_toomuch[plain] PASSED                       [  8%]
tests/t0_http.py::test_write_toolittle[plain] PASSED                     [  8%]
tests/t0_http.py::test_write_toolittle2[plain] PASSED                    [  8%]
tests/t0_http.py::test_write_toolittle3[plain] PASSED                    [  8%]
tests/t0_http.py::test_put[plain] PASSED                                 [  9%]
tests/t0_http.py::test_put_separate[plain] PASSED                        [  9%]
tests/t0_http.py::test_100cont[plain] PASSED                             [  9%]
tests/t0_http.py::test_100cont_2[plain] PASSED                           [  9%]
tests/t0_http.py::test_100cont_3[plain] PASSED                           [ 10%]
tests/t0_http.py::test_aborted_write1[plain] PASSED                      [ 10%]
tests/t0_http.py::test_aborted_write2[plain] PASSED                      [ 10%]
tests/t0_http.py::test_read_toomuch[plain] PASSED                        [ 10%]
tests/t0_http.py::test_read_toolittle[plain] PASSED                      [ 11%]
tests/t0_http.py::test_empty_response[plain] PASSED                      [ 11%]
tests/t0_http.py::test_head[plain] PASSED                                [ 11%]
tests/t0_http.py::test_smallbuffer[plain-63] PASSED                      [ 11%]
tests/t0_http.py::test_smallbuffer[plain-64] PASSED                      [ 12%]
tests/t0_http.py::test_smallbuffer[plain-65] PASSED                      [ 12%]
tests/t0_http.py::test_smallbuffer[plain-100] PASSED                     [ 12%]
tests/t0_http.py::test_smallbuffer[plain-99] PASSED                      [ 12%]
tests/t0_http.py::test_smallbuffer[plain-103] PASSED                     [ 13%]
tests/t0_http.py::test_smallbuffer[plain-500] PASSED                     [ 13%]
tests/t0_http.py::test_smallbuffer[plain-511] PASSED                     [ 13%]
tests/t0_http.py::test_smallbuffer[plain-512] PASSED                     [ 13%]
tests/t0_http.py::test_smallbuffer[plain-513] PASSED                     [ 14%]
tests/t0_http.py::test_mutable_read[plain] PASSED                        [ 14%]
tests/t0_http.py::test_recv_timeout[plain] PASSED                        [ 14%]
tests/t0_http.py::test_send_timeout[plain] PASSED                        [ 14%]
tests/t0_http.py::test_request_timeout[plain] PASSED                     [ 15%]
tests/t0_http.py::test_get_pipeline[ssl] PASSED                          [ 15%]
tests/t0_http.py::test_blocking_send[ssl] PASSED                         [ 15%]
tests/t0_http.py::test_blocking_read[ssl] PASSED                         [ 15%]
tests/t0_http.py::test_discard[ssl] PASSED                               [ 16%]
tests/t0_http.py::test_discard_chunked[ssl] PASSED                       [ 16%]
tests/t0_http.py::test_read_text[ssl] PASSED                             [ 16%]
tests/t0_http.py::test_read_text2[ssl] PASSED                            [ 16%]
tests/t0_http.py::test_read_text3[ssl] PASSED                            [ 17%]
tests/t0_http.py::test_read_identity[ssl] PASSED                         [ 17%]
tests/t0_http.py::test_conn_close_1[ssl] PASSED                          [ 17%]
tests/t0_http.py::test_conn_close_2[ssl] PASSED                          [ 17%]
tests/t0_http.py::test_conn_close_3[ssl] PASSED                          [ 18%]
tests/t0_http.py::test_conn_close_4[ssl] PASSED                          [ 18%]
tests/t0_http.py::test_conn_close_5[ssl] PASSED                          [ 18%]
tests/t0_http.py::test_read_chunked[ssl] PASSED                          [ 18%]
tests/t0_http.py::test_read_chunked2[ssl] PASSED                         [ 19%]
tests/t0_http.py::test_double_read[ssl] PASSED                           [ 19%]
tests/t0_http.py::test_read_raw[ssl] PASSED                              [ 19%]
tests/t0_http.py::test_missing_content_length[ssl] PASSED                [ 19%]
tests/t0_http.py::test_abort_read[ssl] PASSED                            [ 20%]
tests/t0_http.py::test_abort_write[ssl] PASSED                           [ 20%]
tests/t0_http.py::test_write_toomuch[ssl] PASSED                         [ 20%]
tests/t0_http.py::test_write_toolittle[ssl] PASSED                       [ 20%]
tests/t0_http.py::test_write_toolittle2[ssl] PASSED                      [ 21%]
tests/t0_http.py::test_write_toolittle3[ssl] PASSED                      [ 21%]
tests/t0_http.py::test_put[ssl] PASSED                                   [ 21%]
tests/t0_http.py::test_put_separate[ssl] PASSED                          [ 21%]
tests/t0_http.py::test_100cont[ssl] PASSED                               [ 22%]
tests/t0_http.py::test_100cont_2[ssl] PASSED                             [ 22%]
tests/t0_http.py::test_100cont_3[ssl] PASSED                             [ 22%]
tests/t0_http.py::test_aborted_write1[ssl] PASSED                        [ 22%]
tests/t0_http.py::test_aborted_write2[ssl] FAILED                        [ 23%]
tests/t0_http.py::test_read_toomuch[ssl] PASSED                          [ 23%]
tests/t0_http.py::test_read_toolittle[ssl] PASSED                        [ 23%]
tests/t0_http.py::test_empty_response[ssl] PASSED                        [ 23%]
tests/t0_http.py::test_head[ssl] PASSED                                  [ 24%]
tests/t0_http.py::test_smallbuffer[ssl-63] PASSED                        [ 24%]
tests/t0_http.py::test_smallbuffer[ssl-64] PASSED                        [ 24%]
tests/t0_http.py::test_smallbuffer[ssl-65] PASSED                        [ 24%]
tests/t0_http.py::test_smallbuffer[ssl-100] PASSED                       [ 25%]
tests/t0_http.py::test_smallbuffer[ssl-99] PASSED                        [ 25%]
tests/t0_http.py::test_smallbuffer[ssl-103] PASSED                       [ 25%]
tests/t0_http.py::test_smallbuffer[ssl-500] PASSED                       [ 25%]
tests/t0_http.py::test_smallbuffer[ssl-511] PASSED                       [ 26%]
tests/t0_http.py::test_smallbuffer[ssl-512] PASSED                       [ 26%]
tests/t0_http.py::test_smallbuffer[ssl-513] PASSED                       [ 26%]
tests/t0_http.py::test_mutable_read[ssl] PASSED                          [ 26%]
tests/t0_http.py::test_recv_timeout[ssl] PASSED                          [ 27%]
tests/t0_http.py::test_send_timeout[ssl] PASSED                          [ 27%]
tests/t0_http.py::test_request_timeout_two SKIPPED (no internet acce...) [ 27%]
tests/t1_backends.py::test_readinto_write_fh[local/raw0] PASSED          [ 27%]
tests/t1_backends.py::test_readinto_write_fh[mock-s3c/raw] PASSED        [ 28%]
tests/t1_backends.py::test_readinto_write_fh[mock-s3c4/raw] PASSED       [ 28%]
tests/t1_backends.py::test_readinto_write_fh[mock-swift/raw0] PASSED     [ 28%]
tests/t1_backends.py::test_readinto_write_fh[mock-swift/raw1] PASSED     [ 28%]
tests/t1_backends.py::test_readinto_write_fh[mock-swift/raw2] PASSED     [ 29%]
tests/t1_backends.py::test_readinto_write_fh[local/aes] PASSED           [ 29%]
tests/t1_backends.py::test_readinto_write_fh[local/aes+zlib] PASSED      [ 29%]
tests/t1_backends.py::test_readinto_write_fh[local/plain] PASSED         [ 29%]
tests/t1_backends.py::test_readinto_write_fh[local/zlib] PASSED          [ 30%]
tests/t1_backends.py::test_readinto_write_fh[local/bzip2] PASSED         [ 30%]
tests/t1_backends.py::test_readinto_write_fh[local/lzma] PASSED          [ 30%]
tests/t1_backends.py::test_readinto_write_fh[local/raw1] PASSED          [ 30%]
tests/t1_backends.py::test_write_fh_partial[local/plain] PASSED          [ 31%]
tests/t1_backends.py::test_write_fh_partial[mock-s3c/plain] PASSED       [ 31%]
tests/t1_backends.py::test_write_fh_partial[mock-s3c4/plain] PASSED      [ 31%]
tests/t1_backends.py::test_write_fh_partial[mock-swift/plain0] PASSED    [ 31%]
tests/t1_backends.py::test_write_fh_partial[mock-swift/plain1] PASSED    [ 32%]
tests/t1_backends.py::test_write_fh_partial[mock-swift/plain2] PASSED    [ 32%]
tests/t1_backends.py::test_write_fh_partial[local/raw] PASSED            [ 32%]
tests/t1_backends.py::test_write_fh_partial[mock-s3c/raw] PASSED         [ 32%]
tests/t1_backends.py::test_write_fh_partial[mock-s3c4/raw] PASSED        [ 33%]
tests/t1_backends.py::test_write_fh_partial[mock-swift/raw0] PASSED      [ 33%]
tests/t1_backends.py::test_write_fh_partial[mock-swift/raw1] PASSED      [ 33%]
tests/t1_backends.py::test_write_fh_partial[mock-swift/raw2] PASSED      [ 33%]
tests/t1_backends.py::test_write_fh_partial[local/aes+zlib] PASSED       [ 34%]
tests/t1_backends.py::test_write_fh_partial[mock-s3c/aes+zlib] PASSED    [ 34%]
tests/t1_backends.py::test_write_fh_partial[mock-s3c4/aes+zlib] PASSED   [ 34%]
tests/t1_backends.py::test_write_fh_partial[mock-swift/aes+zlib0] PASSED [ 34%]
tests/t1_backends.py::test_write_fh_partial[mock-swift/aes+zlib1] PASSED [ 35%]
tests/t1_backends.py::test_write_fh_partial[mock-swift/aes+zlib2] PASSED [ 35%]
tests/t1_backends.py::test_write_fh_off[local/plain] PASSED              [ 35%]
tests/t1_backends.py::test_write_fh_off[mock-s3c/plain] PASSED           [ 35%]
tests/t1_backends.py::test_write_fh_off[mock-s3c4/plain] PASSED          [ 36%]
tests/t1_backends.py::test_write_fh_off[mock-swift/plain0] PASSED        [ 36%]
tests/t1_backends.py::test_write_fh_off[mock-swift/plain1] PASSED        [ 36%]
tests/t1_backends.py::test_write_fh_off[mock-swift/plain2] PASSED        [ 36%]
tests/t1_backends.py::test_write_fh_off[local/raw] PASSED                [ 37%]
tests/t1_backends.py::test_write_fh_off[mock-s3c/raw] PASSED             [ 37%]
tests/t1_backends.py::test_write_fh_off[mock-s3c4/raw] PASSED            [ 37%]
tests/t1_backends.py::test_write_fh_off[mock-swift/raw0] PASSED          [ 37%]
tests/t1_backends.py::test_write_fh_off[mock-swift/raw1] PASSED          [ 38%]
tests/t1_backends.py::test_write_fh_off[mock-swift/raw2] PASSED          [ 38%]
tests/t1_backends.py::test_write_fh_off[local/aes+zlib] PASSED           [ 38%]
tests/t1_backends.py::test_write_fh_off[mock-s3c/aes+zlib] PASSED        [ 38%]
tests/t1_backends.py::test_write_fh_off[mock-s3c4/aes+zlib] PASSED       [ 39%]
tests/t1_backends.py::test_write_fh_off[mock-swift/aes+zlib0] PASSED     [ 39%]
tests/t1_backends.py::test_write_fh_off[mock-swift/aes+zlib1] PASSED     [ 39%]
tests/t1_backends.py::test_write_fh_off[mock-swift/aes+zlib2] PASSED     [ 39%]
tests/t1_backends.py::test_issue114[mock-swift/raw0] PASSED              [ 40%]
tests/t1_backends.py::test_issue114[mock-swift/raw1] PASSED              [ 40%]
tests/t1_backends.py::test_issue114[mock-swift/raw2] PASSED              [ 40%]
tests/t1_backends.py::test_complex_meta[local/raw] PASSED                [ 40%]
tests/t1_backends.py::test_complex_meta[mock-s3c/raw] PASSED             [ 41%]
tests/t1_backends.py::test_complex_meta[mock-s3c4/raw] PASSED            [ 41%]
tests/t1_backends.py::test_complex_meta[mock-swift/raw0] PASSED          [ 41%]
tests/t1_backends.py::test_complex_meta[mock-swift/raw1] PASSED          [ 41%]
tests/t1_backends.py::test_complex_meta[mock-swift/raw2] PASSED          [ 42%]
tests/t1_backends.py::test_complex_meta[local/aes+zlib] PASSED           [ 42%]
tests/t1_backends.py::test_list[local/aes] PASSED                        [ 42%]
tests/t1_backends.py::test_list[mock-s3c/aes] PASSED                     [ 42%]
tests/t1_backends.py::test_list[mock-s3c4/aes] PASSED                    [ 43%]
tests/t1_backends.py::test_list[mock-swift/aes0] PASSED                  [ 43%]
tests/t1_backends.py::test_list[mock-swift/aes1] PASSED                  [ 43%]
tests/t1_backends.py::test_list[mock-swift/aes2] PASSED                  [ 43%]
tests/t1_backends.py::test_delete[local/aes] PASSED                      [ 44%]
tests/t1_backends.py::test_delete[mock-s3c/aes] PASSED                   [ 44%]
tests/t1_backends.py::test_delete[mock-s3c4/aes] PASSED                  [ 44%]
tests/t1_backends.py::test_delete[mock-swift/aes0] PASSED                [ 44%]
tests/t1_backends.py::test_delete[mock-swift/aes1] PASSED                [ 45%]
tests/t1_backends.py::test_delete[mock-swift/aes2] PASSED                [ 45%]
tests/t1_backends.py::test_delete_non_existing[local/aes] PASSED         [ 45%]
tests/t1_backends.py::test_delete_non_existing[mock-s3c/aes] PASSED      [ 45%]
tests/t1_backends.py::test_delete_non_existing[mock-s3c4/aes] PASSED     [ 46%]
tests/t1_backends.py::test_delete_non_existing[mock-swift/aes0] PASSED   [ 46%]
tests/t1_backends.py::test_delete_non_existing[mock-swift/aes1] PASSED   [ 46%]
tests/t1_backends.py::test_delete_non_existing[mock-swift/aes2] PASSED   [ 46%]
tests/t1_backends.py::test_delete_b2_versions[backend0] SKIPPED (got...) [ 47%]
tests/t1_backends.py::test_delete_multi[local/aes] PASSED                [ 47%]
tests/t1_backends.py::test_delete_multi[mock-s3c/aes] SKIPPED (backe...) [ 47%]
tests/t1_backends.py::test_delete_multi[mock-s3c4/aes] SKIPPED (back...) [ 47%]
tests/t1_backends.py::test_delete_multi[mock-swift/aes0] SKIPPED (ba...) [ 48%]
tests/t1_backends.py::test_delete_multi[mock-swift/aes1] SKIPPED (ba...) [ 48%]
tests/t1_backends.py::test_delete_multi[mock-swift/aes2] PASSED          [ 48%]
tests/t1_backends.py::test_corruption[local/aes] PASSED                  [ 48%]
tests/t1_backends.py::test_corruption[local/aes+zlib] PASSED             [ 49%]
tests/t1_backends.py::test_corruption[local/zlib] PASSED                 [ 49%]
tests/t1_backends.py::test_corruption[local/bzip2] PASSED                [ 49%]
tests/t1_backends.py::test_corruption[local/lzma] PASSED                 [ 50%]
tests/t1_backends.py::test_extra_data[local/aes] PASSED                  [ 50%]
tests/t1_backends.py::test_extra_data[local/aes+zlib] PASSED             [ 50%]
tests/t1_backends.py::test_extra_data[local/zlib] PASSED                 [ 50%]
tests/t1_backends.py::test_extra_data[local/bzip2] PASSED                [ 51%]
tests/t1_backends.py::test_extra_data[local/lzma] PASSED                 [ 51%]
tests/t1_backends.py::test_encryption[local/aes] PASSED                  [ 51%]
tests/t1_backends.py::test_encryption[local/aes+zlib] PASSED             [ 51%]
tests/t1_backends.py::test_replay[local/aes] PASSED                      [ 52%]
tests/t1_backends.py::test_replay[local/aes+zlib] PASSED                 [ 52%]
tests/t1_backends.py::test_list_bug[mock-s3c/raw] PASSED                 [ 52%]
tests/t1_backends.py::test_corrupted_get[mock-s3c/aes+zlib] PASSED       [ 52%]
tests/t1_backends.py::test_corrupted_meta[mock-s3c/plain] PASSED         [ 53%]
tests/t1_backends.py::test_corrupted_meta[mock-s3c/raw] PASSED           [ 53%]
tests/t1_backends.py::test_corrupted_meta[mock-s3c/aes+zlib] PASSED      [ 53%]
tests/t1_backends.py::test_corrupted_put[mock-s3c/plain] PASSED          [ 53%]
tests/t1_backends.py::test_corrupted_put[mock-s3c/raw] PASSED            [ 54%]
tests/t1_backends.py::test_corrupted_put[mock-s3c/aes+zlib] PASSED       [ 54%]
tests/t1_backends.py::test_get_s3error[mock-s3c/plain] PASSED            [ 54%]
tests/t1_backends.py::test_get_s3error[mock-s3c/raw] PASSED              [ 54%]
tests/t1_backends.py::test_get_s3error[mock-s3c/aes+zlib] PASSED         [ 55%]
tests/t1_backends.py::test_head_s3error[mock-s3c/plain] PASSED           [ 55%]
tests/t1_backends.py::test_head_s3error[mock-s3c/raw] PASSED             [ 55%]
tests/t1_backends.py::test_head_s3error[mock-s3c/aes+zlib] PASSED        [ 55%]
tests/t1_backends.py::test_delete_s3error[mock-s3c/raw] PASSED           [ 56%]
tests/t1_backends.py::test_backoff[mock-s3c/raw] PASSED                  [ 56%]
tests/t1_backends.py::test_httperror[mock-s3c/aes+zlib] PASSED           [ 56%]
tests/t1_backends.py::test_put_s3error_early[mock-s3c/aes+zlib] PASSED   [ 56%]
tests/t1_backends.py::test_put_s3error_med[mock-s3c/aes+zlib] PASSED     [ 57%]
tests/t1_backends.py::test_put_s3error_late[mock-s3c/aes+zlib] PASSED    [ 57%]
tests/t1_backends.py::test_issue58[mock-s3c/aes+zlib] PASSED             [ 57%]
tests/t1_backends.py::test_issue58_b[mock-s3c/aes+zlib] PASSED           [ 57%]
tests/t1_backends.py::test_expired_token_get[backend0] SKIPPED (got ...) [ 58%]
tests/t1_backends.py::test_expired_token_put[backend0] SKIPPED (got ...) [ 58%]
tests/t1_backends.py::test_conn_abort[mock-s3c/aes+zlib] PASSED          [ 58%]
tests/t1_database.py::test_track_dirty PASSED                            [ 58%]
tests/t1_database.py::test_track_dirty_symlink PASSED                    [ 59%]
tests/t1_database.py::test_track_dirty_count PASSED                      [ 59%]
tests/t1_database.py::test_upload_download[True] PASSED                  [ 59%]
tests/t1_database.py::test_upload_download[False] PASSED                 [ 59%]
tests/t1_database.py::test_checkpoint PASSED                             [ 60%]
tests/t1_database.py::test_versioning PASSED                             [ 60%]
tests/t1_database.py::test_expiration_nodup PASSED                       [ 60%]
tests/t1_database.py::test_expiration_dup1 PASSED                        [ 60%]
tests/t1_database.py::test_expiration_dup2 PASSED                        [ 61%]
tests/t1_database.py::test_expiration_dup3 PASSED                        [ 61%]
tests/t1_database.py::test_expiration_smaller PASSED                     [ 61%]
tests/t1_database.py::test_expiration_downup PASSED                      [ 61%]
tests/t1_database.py::test_download_shorter[True] PASSED                 [ 62%]
tests/t1_database.py::test_download_shorter[False] PASSED                [ 62%]
tests/t1_retry.py::test_retry PASSED                                     [ 62%]
tests/t1_retry.py::test_is_retry PASSED                                  [ 62%]
tests/t1_retry.py::test_logging PASSED                                   [ 63%]
tests/t1_serialization.py::test_simple PASSED                            [ 63%]
tests/t1_serialization.py::test_wrong_key PASSED                         [ 63%]
tests/t1_serialization.py::test_cmplx_value PASSED                       [ 63%]
tests/t1_serialization.py::test_thaw_errors PASSED                       [ 64%]
tests/t1_serialization.py::test_checksum PASSED                          [ 64%]
tests/t1_serialization.py::test_checksum_bytes PASSED                    [ 64%]
tests/t2_block_cache.py::test_thread_hang PASSED                         [ 64%]
tests/t2_block_cache.py::test_get PASSED                                 [ 65%]
tests/t2_block_cache.py::test_expire PASSED                              [ 65%]
tests/t2_block_cache.py::test_upload PASSED                              [ 65%]
tests/t2_block_cache.py::test_remove_referenced PASSED                   [ 65%]
tests/t2_block_cache.py::test_remove_cache PASSED                        [ 66%]
tests/t2_block_cache.py::test_upload_race PASSED                         [ 66%]
tests/t2_block_cache.py::test_expire_race PASSED                         [ 66%]
tests/t2_block_cache.py::test_parallel_expire PASSED                     [ 66%]
tests/t2_block_cache.py::test_remove_cache_db PASSED                     [ 67%]
tests/t2_block_cache.py::test_remove_db PASSED                           [ 67%]
tests/t3_fs_api.py::test_getattr_root PASSED                             [ 67%]
tests/t3_fs_api.py::test_create PASSED                                   [ 67%]
tests/t3_fs_api.py::test_extstat PASSED                                  [ 68%]
tests/t3_fs_api.py::test_getxattr PASSED                                 [ 68%]
tests/t3_fs_api.py::test_link PASSED                                     [ 68%]
tests/t3_fs_api.py::test_listxattr PASSED                                [ 68%]
tests/t3_fs_api.py::test_read PASSED                                     [ 69%]
tests/t3_fs_api.py::test_readdir PASSED                                  [ 69%]
tests/t3_fs_api.py::test_forget PASSED                                   [ 69%]
tests/t3_fs_api.py::test_removexattr PASSED                              [ 69%]
tests/t3_fs_api.py::test_rename PASSED                                   [ 70%]
tests/t3_fs_api.py::test_rename2 PASSED                                  [ 70%]
tests/t3_fs_api.py::test_replace_file PASSED                             [ 70%]
tests/t3_fs_api.py::test_replace_dir PASSED                              [ 70%]
tests/t3_fs_api.py::test_setattr_one PASSED                              [ 71%]
tests/t3_fs_api.py::test_setattr_two PASSED                              [ 71%]
tests/t3_fs_api.py::test_setattr_large PASSED                            [ 71%]
tests/t3_fs_api.py::test_truncate PASSED                                 [ 71%]
tests/t3_fs_api.py::test_truncate_0 PASSED                               [ 72%]
tests/t3_fs_api.py::test_setxattr PASSED                                 [ 72%]
tests/t3_fs_api.py::test_names PASSED                                    [ 72%]
tests/t3_fs_api.py::test_statfs PASSED                                   [ 72%]
tests/t3_fs_api.py::test_symlink PASSED                                  [ 73%]
tests/t3_fs_api.py::test_unlink PASSED                                   [ 73%]
tests/t3_fs_api.py::test_rmdir PASSED                                    [ 73%]
tests/t3_fs_api.py::test_relink PASSED                                   [ 73%]
tests/t3_fs_api.py::test_write PASSED                                    [ 74%]
tests/t3_fs_api.py::test_fsync PASSED                                    [ 74%]
tests/t3_fs_api.py::test_failsafe PASSED                                 [ 74%]
tests/t3_fs_api.py::test_create_open PASSED                              [ 74%]
tests/t3_fs_api.py::test_open_truncate PASSED                            [ 75%]
tests/t3_fs_api.py::test_edit PASSED                                     [ 75%]
tests/t3_fs_api.py::test_copy_tree PASSED                                [ 75%]
tests/t3_fs_api.py::test_copy_tree_2 PASSED                              [ 75%]
tests/t3_fs_api.py::test_lock_tree PASSED                                [ 76%]
tests/t3_fs_api.py::test_remove_tree PASSED                              [ 76%]
tests/t3_fsck.py::fsck_tests::test_cache PASSED                          [ 76%]
tests/t3_fsck.py::fsck_tests::test_contents_inode PASSED                 [ 76%]
tests/t3_fsck.py::fsck_tests::test_contents_inode_p PASSED               [ 77%]
tests/t3_fsck.py::fsck_tests::test_contents_name PASSED                  [ 77%]
tests/t3_fsck.py::fsck_tests::test_ext_attrs_inode PASSED                [ 77%]
tests/t3_fsck.py::fsck_tests::test_ext_attrs_name PASSED                 [ 77%]
tests/t3_fsck.py::fsck_tests::test_inode_blocks_inode PASSED             [ 78%]
tests/t3_fsck.py::fsck_tests::test_inode_blocks_obj_id PASSED            [ 78%]
tests/t3_fsck.py::fsck_tests::test_inodes_size PASSED                    [ 78%]
tests/t3_fsck.py::fsck_tests::test_lof1 PASSED                           [ 78%]
tests/t3_fsck.py::fsck_tests::test_lof2 PASSED                           [ 79%]
tests/t3_fsck.py::fsck_tests::test_lof_issue_273 PASSED                  [ 79%]
tests/t3_fsck.py::fsck_tests::test_loops PASSED                          [ 79%]
tests/t3_fsck.py::fsck_tests::test_missing_obj PASSED                    [ 79%]
tests/t3_fsck.py::fsck_tests::test_name_refcount PASSED                  [ 80%]
tests/t3_fsck.py::fsck_tests::test_obj_refcounts PASSED                  [ 80%]
tests/t3_fsck.py::fsck_tests::test_objects_hash PASSED                   [ 80%]
tests/t3_fsck.py::fsck_tests::test_objects_id PASSED                     [ 80%]
tests/t3_fsck.py::fsck_tests::test_orphaned_inode PASSED                 [ 81%]
tests/t3_fsck.py::fsck_tests::test_orphaned_name PASSED                  [ 81%]
tests/t3_fsck.py::fsck_tests::test_orphaned_obj PASSED                   [ 81%]
tests/t3_fsck.py::fsck_tests::test_symlinks_inode PASSED                 [ 81%]
tests/t3_fsck.py::fsck_tests::test_tmpfile PASSED                        [ 82%]
tests/t3_fsck.py::fsck_tests::test_unix_blocks PASSED                    [ 82%]
tests/t3_fsck.py::fsck_tests::test_unix_child PASSED                     [ 82%]
tests/t3_fsck.py::fsck_tests::test_unix_nomode_dir PASSED                [ 82%]
tests/t3_fsck.py::fsck_tests::test_unix_nomode_reg PASSED                [ 83%]
tests/t3_fsck.py::fsck_tests::test_unix_rdev PASSED                      [ 83%]
tests/t3_fsck.py::fsck_tests::test_unix_size PASSED                      [ 83%]
tests/t3_fsck.py::fsck_tests::test_unix_size_symlink PASSED              [ 83%]
tests/t3_fsck.py::fsck_tests::test_unix_symlink_no_target PASSED         [ 84%]
tests/t3_fsck.py::fsck_tests::test_unix_target PASSED                    [ 84%]
tests/t3_fsck.py::fsck_tests::test_wrong_inode_refcount PASSED           [ 84%]
tests/t3_inode_cache.py::cache_tests::test_create PASSED                 [ 84%]
tests/t3_inode_cache.py::cache_tests::test_del PASSED                    [ 85%]
tests/t3_inode_cache.py::cache_tests::test_get PASSED                    [ 85%]
tests/t3_verify.py::test_missing[True] PASSED                            [ 85%]
tests/t3_verify.py::test_missing[False] PASSED                           [ 85%]
tests/t3_verify.py::test_corrupted_head[True] PASSED                     [ 86%]
tests/t3_verify.py::test_corrupted_head[False] PASSED                    [ 86%]
tests/t3_verify.py::test_corrupted_body[True] PASSED                     [ 86%]
tests/t3_verify.py::test_corrupted_body[False] PASSED                    [ 86%]
tests/t3_verify.py::test_truncated_body[True] PASSED                     [ 87%]
tests/t3_verify.py::test_truncated_body[False] PASSED                    [ 87%]
tests/t3_verify.py::test_corrupted_hash PASSED                           [ 87%]
tests/t4_adm.py::TestFuse::test SKIPPED (Can't find fusermount execu...) [ 87%]
tests/t4_adm.py::AdmTests::test_clear PASSED                             [ 88%]
tests/t4_adm.py::AdmTests::test_key_recovery PASSED                      [ 88%]
tests/t4_adm.py::AdmTests::test_passphrase PASSED                        [ 88%]
tests/t4_adm.py::TestMetadataRestore::test SKIPPED (Can't find fuser...) [ 88%]
tests/t4_authinfo.py::test_invalid_option PASSED                         [ 89%]
tests/t4_authinfo.py::test_invalid_backend_option PASSED                 [ 89%]
tests/t4_authinfo.py::test_option_precedence PASSED                      [ 89%]
tests/t4_authinfo.py::test_passphrase PASSED                             [ 89%]
tests/t4_fuse.py::TestFuse::test SKIPPED (Can't find fusermount exec...) [ 90%]
tests/t5_cache.py::TestPerstCache::test SKIPPED (Can't find fusermou...) [ 90%]
tests/t5_cache.py::TestPerstCache::test_cache_upload SKIPPED (Can't ...) [ 90%]
tests/t5_cache.py::TestPerstCache::test_cache_flush[True] SKIPPED (C...) [ 90%]
tests/t5_cache.py::TestPerstCache::test_cache_flush[False] SKIPPED (...) [ 91%]
tests/t5_cache.py::TestPerstCache::test_cache_flush_unclean SKIPPED      [ 91%]
tests/t5_cp.py::TestCp::test SKIPPED (Can't find fusermount executable)  [ 91%]
tests/t5_cp.py::TestCp::test_bg SKIPPED (Can't find fusermount execu...) [ 91%]
tests/t5_cp.py::TestCp::test_cp_inode_invalidate SKIPPED (Can't find...) [ 92%]
tests/t5_ctrl.py::TestCtrl::test SKIPPED (Can't find fusermount exec...) [ 92%]
tests/t5_failsafe.py::TestFailsafe::test SKIPPED (Can't find fusermo...) [ 92%]
tests/t5_failsafe.py::TestSigInt::test SKIPPED (Can't find fusermoun...) [ 92%]
tests/t5_full.py::TestFull::test SKIPPED (Can't find fusermount exec...) [ 93%]
tests/t5_full.py::TestFulls3::test SKIPPED (Can't find fusermount ex...) [ 93%]
tests/t5_full.py::TestFullgs::test SKIPPED (Can't find fusermount ex...) [ 93%]
tests/t5_full.py::TestFulls3c::test SKIPPED (Can't find fusermount e...) [ 93%]
tests/t5_full.py::TestFulls3c4::test SKIPPED (Can't find fusermount ...) [ 94%]
tests/t5_full.py::TestFullswift::test SKIPPED (Can't find fusermount...) [ 94%]
tests/t5_full.py::TestFullswiftks::test SKIPPED (Can't find fusermou...) [ 94%]
tests/t5_full.py::TestFullrackspace::test SKIPPED (Can't find fuserm...) [ 94%]
tests/t5_full.py::TestFullb2::test SKIPPED (Can't find fusermount ex...) [ 95%]
tests/t5_lock_rm.py::TestLockRemove::test SKIPPED (Can't find fuserm...) [ 95%]
tests/t6_upgrade.py::TestUpgrade::test SKIPPED (rsync not installed)     [ 95%]
tests/t6_upgrade.py::TestPlainUpgrade::test SKIPPED (rsync not insta...) [ 95%]
tests/t6_upgrade.py::TestPlains3Upgrade::test SKIPPED (rsync not ins...) [ 96%]
tests/t6_upgrade.py::Tests3Upgrade::test SKIPPED (rsync not installed)   [ 96%]
tests/t6_upgrade.py::TestPlaingsUpgrade::test SKIPPED (rsync not ins...) [ 96%]
tests/t6_upgrade.py::TestgsUpgrade::test SKIPPED (rsync not installed)   [ 96%]
tests/t6_upgrade.py::TestPlains3cUpgrade::test SKIPPED (rsync not in...) [ 97%]
tests/t6_upgrade.py::Tests3cUpgrade::test SKIPPED (rsync not installed)  [ 97%]
tests/t6_upgrade.py::TestPlains3c4Upgrade::test SKIPPED (rsync not i...) [ 97%]
tests/t6_upgrade.py::Tests3c4Upgrade::test SKIPPED (rsync not installed) [ 97%]
tests/t6_upgrade.py::TestPlainswiftUpgrade::test SKIPPED (rsync not ...) [ 98%]
tests/t6_upgrade.py::TestswiftUpgrade::test SKIPPED (rsync not insta...) [ 98%]
tests/t6_upgrade.py::TestPlainswiftksUpgrade::test SKIPPED (rsync no...) [ 98%]
tests/t6_upgrade.py::TestswiftksUpgrade::test SKIPPED (rsync not ins...) [ 98%]
tests/t6_upgrade.py::TestPlainrackspaceUpgrade::test SKIPPED (rsync ...) [ 99%]
tests/t6_upgrade.py::TestrackspaceUpgrade::test SKIPPED (rsync not i...) [ 99%]
tests/t6_upgrade.py::TestPlainb2Upgrade::test SKIPPED (rsync not ins...) [ 99%]
tests/t6_upgrade.py::Testb2Upgrade::test SKIPPED (rsync not installed)   [100%]

=================================== FAILURES ===================================
___________________________ test_aborted_write2[ssl] ___________________________
Traceback (most recent call last):
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 341, in from_call
    result: TResult | None = func()
                             ^^^^^^
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 242, in <lambda>
    lambda: runtest_hook(item=item, **kwds), when=when, reraise=reraise
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513, in __call__
    return self._hookexec(self.name, self._hookimpls.copy(), kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120, in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 182, in _multicall
    return outcome.get_result()
           ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_result.py", line 100, in get_result
    raise exc.with_traceback(exc.__traceback__)
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 167, in _multicall
    teardown.throw(outcome._exception)
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py", line 92, in pytest_runtest_call
    yield from thread_exception_runtest_hook()
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py", line 68, in thread_exception_runtest_hook
    yield
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 167, in _multicall
    teardown.throw(outcome._exception)
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/unraisableexception.py", line 95, in pytest_runtest_call
    yield from unraisable_exception_runtest_hook()
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/unraisableexception.py", line 70, in unraisable_exception_runtest_hook
    yield
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 167, in _multicall
    teardown.throw(outcome._exception)
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/logging.py", line 846, in pytest_runtest_call
    yield from self._runtest_for(item, "call")
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/logging.py", line 829, in _runtest_for
    yield
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 167, in _multicall
    teardown.throw(outcome._exception)
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/capture.py", line 898, in pytest_runtest_call
    return (yield)
            ^^^^^
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 167, in _multicall
    teardown.throw(outcome._exception)
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/skipping.py", line 257, in pytest_runtest_call
    return (yield)
            ^^^^^
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103, in _multicall
    res = hook_impl.function(*args)
          ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 174, in pytest_runtest_call
    item.runtest()
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/python.py", line 1627, in runtest
    self.ihook.pytest_pyfunc_call(pyfuncitem=self)
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513, in __call__
    return self._hookexec(self.name, self._hookimpls.copy(), kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120, in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 182, in _multicall
    return outcome.get_result()
           ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_result.py", line 100, in get_result
    raise exc.with_traceback(exc.__traceback__)
  File "/nix/store/fbbyfni2ccjw8r7rh7ww3x8ky1yk4hi7-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103, in _multicall
    res = hook_impl.function(*args)
          ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/python.py", line 159, in pytest_pyfunc_call
    result = testfunction(**testargs)
             ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/tests/t0_http.py", line 986, in test_aborted_write2
    assert_raises(ConnectionClosed, conn.read_response)
  File "/nix/store/094gpcj7d1z8wdvymhxvi2rns757vb2p-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/python_api.py", line 976, in raises
    func(*args[1:], **kwargs)
  File "/build/source/src/s3ql/http.py", line 735, in read_response
    return eval_coroutine(self.co_read_response())
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/src/s3ql/http.py", line 1395, in eval_coroutine
    next(it)
  File "/build/source/src/s3ql/http.py", line 759, in co_read_response
    (status, reason) = await self._co_read_status()
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/src/s3ql/http.py", line 891, in _co_read_status
    line = await self._co_readstr_until(b'\r\n', MAX_LINE_SIZE)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/src/s3ql/http.py", line 1179, in _co_readstr_until
    res = self._try_fill_buffer()
          ^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/src/s3ql/http.py", line 1234, in _try_fill_buffer
    len_ = self._sock.recv_into(memoryview(rbuf.d)[rbuf.e :])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/ssl.py", line 1251, in recv_into
    return self.read(nbytes, buffer)
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/ssl.py", line 1103, in read
    return self._sslobj.read(len, buffer)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ssl.SSLError: [SSL: UNEXPECTED_EOF_WHILE_READING] unexpected eof while reading (_ssl.c:2580)
=============================== warnings summary ===============================
t3_fs_api.py::test_create_open
  /build/source/tests/conftest.py:131: ResourceWarning: unclosed file <_io.BufferedRandom name='/build/tmp52yv9btr'>
    gc.collect()
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/t0_http.py::test_aborted_write2[ssl] - ssl.SSLError: [SSL: UNEXPECTED_EOF_WHILE_READING] unexpected eof while read...
============ 1 failed, 344 passed, 53 skipped, 1 warning in 50.60s =============
error: builder for '/nix/store/l2hcjjjpv2zi8g73k3bn6jyjdajabwyi-s3ql-5.2.3.drv' failed with exit code 1;
       last 25 log lines:
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/source/src/s3ql/http.py", line 1179, in _co_readstr_until
       >     res = self._try_fill_buffer()
       >           ^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/source/src/s3ql/http.py", line 1234, in _try_fill_buffer
       >     len_ = self._sock.recv_into(memoryview(rbuf.d)[rbuf.e :])
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/ssl.py", line 1251, in recv_into
       >     return self.read(nbytes, buffer)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/ssl.py", line 1103, in read
       >     return self._sslobj.read(len, buffer)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > ssl.SSLError: [SSL: UNEXPECTED_EOF_WHILE_READING] unexpected eof while reading (_ssl.c:2580)
       > =============================== warnings summary ===============================
       > t3_fs_api.py::test_create_open
       >   /build/source/tests/conftest.py:131: ResourceWarning: unclosed file <_io.BufferedRandom name='/build/tmp52yv9btr'>
       >     gc.collect()
       >   Enable tracemalloc to get traceback where the object was allocated.
       >   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/t0_http.py::test_aborted_write2[ssl] - ssl.SSLError: [SSL: UNEXPECTED_EOF_WHILE_READING] unexpected eof while read...
       > ============ 1 failed, 344 passed, 53 skipped, 1 warning in 50.60s =============
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05.20250505.3730d8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/9rc9abg9f664bjfhzfp4cb8mrwh7b5y4-source`

### Notify maintainers

@rushmorem

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/406074
