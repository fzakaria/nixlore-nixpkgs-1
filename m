From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libs3
Date: Thu, 03 Jul 2025 14:58:04 +0000
Message-ID: <422111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422111
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

Switch to `nixos-25.05-small` and execute `nix build .#libs3`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/1b8fwa8b005s375nbrgnb9njll1kl5j6-libs3-unstable-2019-04-10.drv' failed with exit code 2;
       last 25 log lines:
       >  1158 |     if ((status = curl_easy_setopt                                      \
       >       |                   ^~~~~~~~~~~~~~~~
       > src/request.c:1228:9: note: in expansion of macro 'curl_easy_setopt_safe'
       >  1228 |         curl_easy_setopt_safe(CURLOPT_TIMEOUT_MS, params->timeoutMs);
       >       |         ^~~~~~~~~~~~~~~~~~~~~
       > src/request.c:1158:19: error: call to '_curl_easy_setopt_err_long' declared with attribute warning: curl_easy_setopt expects a long argument []
       >  1158 |     if ((status = curl_easy_setopt                                      \
       >       |                   ^~~~~~~~~~~~~~~~
       > src/request.c:1293:9: note: in expansion of macro 'curl_easy_setopt_safe'
       >  1293 |         curl_easy_setopt_safe(CURLOPT_UPLOAD, 1);
       >       |         ^~~~~~~~~~~~~~~~~~~~~
       > src/request.c:1158:19: error: call to '_curl_easy_setopt_err_long' declared with attribute warning: curl_easy_setopt expects a long argument []
       >  1158 |     if ((status = curl_easy_setopt                                      \
       >       |                   ^~~~~~~~~~~~~~~~
       > src/request.c:1284:9: note: in expansion of macro 'curl_easy_setopt_safe'
       >  1284 |         curl_easy_setopt_safe(CURLOPT_NOBODY, 1);
       >       |         ^~~~~~~~~~~~~~~~~~~~~
       > src/request.c:1158:19: error: call to '_curl_easy_setopt_err_long' declared with attribute warning: curl_easy_setopt expects a long argument []
       >  1158 |     if ((status = curl_easy_setopt                                      \
       >       |                   ^~~~~~~~~~~~~~~~
       > src/request.c:1288:9: note: in expansion of macro 'curl_easy_setopt_safe'
       >  1288 |         curl_easy_setopt_safe(CURLOPT_UPLOAD, 1);
       >       |         ^~~~~~~~~~~~~~~~~~~~~
       > cc1: all warnings being treated as errors
       > make: *** [GNUmakefile:232: build/obj/request.do] Error 1
       For full logs, run:
         nix log /nix/store/1b8fwa8b005s375nbrgnb9njll1kl5j6-libs3-unstable-2019-04-10.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250629.7821ec8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/wm02077z61zbg86ngdmybdzd73asln3w-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/422111
