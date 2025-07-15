From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfid: 0.2.8 -> 0.2.10
Date: Tue, 15 Jul 2025 13:24:15 +0000
Message-ID: <425378.c3073593479@nixpkgs.nixlore.dev>
In-Reply-To: <425378@nixpkgs.nixlore.dev>
References: <425378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425378#issuecomment-3073593479
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425378`
Commit: `00208133ad603dfd1661c2156b858f515f2b3d3b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pdfid
```
$ nom build --file /nix/store/l146qgr3h87rqpscik3zf3248wf3d8rs-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/pol/.cache/nixpkgs-review/pr-425378/nixpkgs nixpkgs-overlays=/tmp/tmpu9g_yyts' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/pol/.cache/nixpkgs-review/pr-425378/nixpkgs --argstr nixpkgs-config-path /tmp/tmp5gzfntqn.nix --argstr attrs-path /home/pol/.cache/nixpkgs-review/pr-425378/attrs.nix
these 3 derivations will be built:
  /nix/store/caq1xnxn357l9hrbj5n3livj3kq87l9q-source.drv
  /nix/store/gyr3y9s3r37xdmbaia0fapgfwhalmw10-pdfid-0.2.10.drv
  /nix/store/2d7a7k18ipg5i9i2j09s3pr9k3y85mxa-review-shell.drv
these 2 paths will be fetched (0.23 MiB download, 2.92 MiB unpacked):
  /nix/store/y1gk13zkawbk0kbywr5wb4r2ayn3nvip-glibc-locales-2.40-66
  /nix/store/37s2n8w7lywsjmn9jnnnbyv13rqrfsnw-wrap-python-hook
copying path '/nix/store/37s2n8w7lywsjmn9jnnnbyv13rqrfsnw-wrap-python-hook' from 'https://cache.nixos.org'
copying path '/nix/store/y1gk13zkawbk0kbywr5wb4r2ayn3nvip-glibc-locales-2.40-66' from 'https://cache.nixos.org'
source> building '/nix/store/caq1xnxn357l9hrbj5n3livj3kq87l9q-source.drv'
source> 
source> trying https://didierstevens.com/files/software/pdfid_0_2_10.zip
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
source> Warning: left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> error: cannot download source from any mirror
error: builder for '/nix/store/caq1xnxn357l9hrbj5n3livj3kq87l9q-source.drv' failed with exit code 1;
       last 17 log lines:
       >
       > trying https://didierstevens.com/files/software/pdfid_0_2_10.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run:
         nix log /nix/store/caq1xnxn357l9hrbj5n3livj3kq87l9q-source.drv
error: 1 dependencies of derivation '/nix/store/gyr3y9s3r37xdmbaia0fapgfwhalmw10-pdfid-0.2.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2d7a7k18ipg5i9i2j09s3pr9k3y85mxa-review-shell.drv' failed to build
┏━ 1 Errors: 
┃ error: builder for '/nix/store/caq1xnxn357l9hrbj5n3livj3kq87l9q-source.drv' failed with exit code 1;
┃        last 17 log lines:
┃        >
┃        > trying https://didierstevens.com/files/software/pdfid_0_2_10.zip
┃        >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
┃        >                                  Dload  Upload   Total   Spent    Left  Speed
┃        >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
┃        > curl: (22) The requested URL returned error: 404
┃        > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
┃        >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
┃        > curl: (22) The requested URL returned error: 404
┃        > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
┃        > Warning: left.
┃        >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
┃        > curl: (22) The requested URL returned error: 404
┃        > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
┃        >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
┃        > curl: (22) The requested URL returned error: 404
┃        > error: cannot download source from any mirror
┃        For full logs, run:
┃          nix log /nix/store/caq1xnxn357l9hrbj5n3livj3kq87l9q-source.drv
┣━ Dependency Graph:
┃    ┌─ ↓ ✔ wrap-python-hook
┃    │  ┌─ ↓ ✔ glibc-locales-2.40-66
┃    ├─ ⚠ source failed with exit code 1 after ⏱ 8s
┃ ┌─ ⏸ pdfid-0.2.10
┃ ⏸ review-shell
┣━━━ Builds          │ Downloads       │ Host                                                 
┃        │     │     │     │     │     │ localhost                                            
┃        │     │     │     │ ↓ 2 │     │ https://cache.nixos.org                              
┗━ ∑ ⏵ 0 │ ✔ 0 │ ⏸ 2 │ ↓ 0 │ ↓ 2 │ ⏸ 0 │ ⚠ Exited after 1 build failures at 15:24:13 after 10s

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/425378
--------- Report for 'x86_64-linux' ---------
1 package failed to build:
pdfid

Logs can be found under:
/home/pol/.cache/nixpkgs-review/pr-425378/logs

error: build log of '/nix/store/gyr3y9s3r37xdmbaia0fapgfwhalmw10-pdfid-0.2.10.drv^*' is not available
error: build log of '/nix/store/ns25vds5kg0dlfv58wv7gc7bqjsbazm7-pdfid-0.2.10' is not available
Posting result comment on https://github.com/NixOS/nixpkgs/pull/425378

$ /nix/store/nxjxm9zzfa73ar4pkww2w55bj0la7iz3-nix-output-monitor-2.1.6/bin/nom-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/pol/.cache/nixpkgs-review/pr-425378/nixpkgs --argstr nixpkgs-config-path /tmp/tmp5gzfntqn.nix --argstr attrs-path /home/pol/.cache/nixpkgs-review/pr-425378/attrs.nix --nix-path 'nixpkgs=/home/pol/.cache/nixpkgs-review/pr-425378/nixpkgs nixpkgs-overlays=/tmp/tmpu9g_yyts' /nix/store/l146qgr3h87rqpscik3zf3248wf3d8rs-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
```
