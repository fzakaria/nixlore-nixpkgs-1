From: "sivizius" <sivizius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hopper
Date: Sat, 05 Apr 2025 21:54:59 +0000
Message-ID: <396434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396434
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- master

### Steps to reproduce

```console
$ NIXPKGS_ALLOW_UNFREE=1 nix shell github:NixOS/nixpkgs/master#hopper --impure -L
```

### Can Hydra reproduce this build failure?

Unfree package not build by hydra.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Hopper-v4> trying https://d2ap6ypl1xbe4k.cloudfront.net/Hopper-v4-5.5.3-Linux-demo.pkg.tar.xz
Hopper-v4>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Hopper-v4>                                  Dload  Upload   Total   Spent    Left  Speed
Hopper-v4>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: d2ap6ypl1xbe4k.cloudfront.net
Hopper-v4> Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
Hopper-v4>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: d2ap6ypl1xbe4k.cloudfront.net
Hopper-v4> Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
Hopper-v4>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: d2ap6ypl1xbe4k.cloudfront.net
Hopper-v4> Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
Hopper-v4>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: d2ap6ypl1xbe4k.cloudfront.net
Hopper-v4> error: cannot download Hopper-v4-5.5.3-Linux-demo.pkg.tar.xz from any mirror
error: builder for '/nix/store/rv6ip2j96szlrcd15xyvq7rcy8frkrk7-Hopper-v4-5.5.3-Linux-demo.pkg.tar.xz.drv' failed with exit code 1;
       last 12 log lines:
       >
       > trying https://d2ap6ypl1xbe4k.cloudfront.net/Hopper-v4-5.5.3-Linux-demo.pkg.tar.xz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: d2ap6ypl1xbe4k.cloudfront.net
       > Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: d2ap6ypl1xbe4k.cloudfront.net
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: d2ap6ypl1xbe4k.cloudfront.net
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: d2ap6ypl1xbe4k.cloudfront.net
       > error: cannot download Hopper-v4-5.5.3-Linux-demo.pkg.tar.xz from any mirror
       For full logs, run 'nix log /nix/store/rv6ip2j96szlrcd15xyvq7rcy8frkrk7-Hopper-v4-5.5.3-Linux-demo.pkg.tar.xz.drv'.
error: 1 dependencies of derivation '/nix/store/82k34y222z3s0xb0ij85l035cfhiq6p6-hopper-5.5.3.drv' failed to build
[Failed with 1]
```

### Additional context

The server https://d2ap6ypl1xbe4k.cloudfront.net/ seems dead.

### System metadata

–

### Notify maintainers

@Enteee 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396434
