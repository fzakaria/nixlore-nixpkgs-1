From: "ram-on" <ram-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: veracrypt: fails to open an encryted file
Date: Sat, 25 Jan 2025 16:31:04 +0000
Message-ID: <376743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376743
X-GitHub-Login: ram-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

VeraCrypt outputs the following error whenever a user tries to open an encrypted file:

```
No such file or directory:
sudo not found in system directories

VeraCrypt::CoreService::SendRequest:317
```

VeraCrypt is unusable right now. 

### Steps to reproduce

1. Open veracrypt
2. Click "Select File" and select an encrypted file
3. Click "Mount"
4. Input password and click "OK"
5. veracrypt outputs:
```
No such file or directory:
sudo not found in system directories

VeraCrypt::CoreService::SendRequest:317
```

### Expected behaviour

Should not output the above error and should open the volume.

### Screenshots

![Image](https://github.com/user-attachments/assets/0b9bfb58-d861-42bc-940c-c7330cb7f811)

### Relevant log output

```console

```

### Additional context

VeraCrypt version: 1.26.18

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.713549.035f8c0853c2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



### Notify maintainers

@dsferruzza  @ryand56 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/376743
