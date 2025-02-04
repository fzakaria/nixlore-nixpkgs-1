From: "VanCoding" <VanCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk: pyopenssl >= 24.3.0 not supported
Date: Tue, 04 Feb 2025 08:07:37 +0000
Message-ID: <379291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379291
X-GitHub-Login: VanCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The google-cloud-sdk package in unstable is using pyopenssl >= 24.3.0, which doesn't seem to be supported.
Because of that I'm running into this: https://github.com/googleapis/google-api-python-client/issues/2554

Or more specifically, if I run `gsutil -m cp -R gs://my-bucket ./local-dir`, I get the following error message: `module 'OpenSSL.crypto' has no attribute 'sign'`

### Steps to reproduce

Sadly I cannot tell yet how to reproduce this properly. When I start the command in the nix-shell on my computer, I don't get this. If i build a container out of it with dockerTools, I start gettting it.

### Expected behaviour

The gsutil command should not fail

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

N/A - only happens in docker

### Notify maintainers

@iammrinal0 @marcusramberg @pradyuman
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379291
