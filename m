From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/roundcube: error change maxAttachmentSize
Date: Thu, 22 May 2025 07:38:51 +0000
Message-ID: <409665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409665
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Error change `maxAttachmentSize`:
```
cat /stderr
```

```
[22-May-2025 07:06:31 UTC] PHP Warning:  Invalid "upload_max_filesize" setting. Invalid quantity "137.000000M", interpreting as "137M" for backwards compatibility in Unknown on line 0
[22-May-2025 07:06:31 UTC] PHP Warning:  Invalid "post_max_size" setting. Invalid quantity "137.000000M", interpreting as "137M" for backwards compatibility in Unknown on line 0

```

### Steps to reproduce

Configure Roundcube:
```
  services.roundcube.maxAttachmentSize = 100;
```

### Expected behaviour

Correct apply configuration

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.138-hardened1, NixOS, 25.11 (Xantusia), 25.11.git.cf77cd29d787M`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/90p3h5mgsv3aijq2xzfdml8q0kkk16xz-nixos/nixos`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409665
