From: "pjjonas" <pjjonas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teamviewer: incoming connection (Windows -> NixOS) doesn't work
Date: Tue, 06 May 2025 13:48:29 +0000
Message-ID: <404645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404645
X-GitHub-Login: pjjonas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When I want to connect from Windows to NixOS using a browser (web.teamviewer.com) the connection doesn't work.
A journal entry of the teamviewer service shows an error:

$ journalctl -fu teamviewerd.service
[...]
[...] teamviewerd[...]: sh: Zeile 1: su: Kommando nicht gefunden.




### Steps to reproduce

Enable and start Teamviewer service on NixOS.
Start the Teamviewer GUI on NixOS.
Connect to NixOS host on web.teamviewer.com

### Expected behaviour

See the NixOS desktop

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05.20250504.979daf3`
 - multi-user?: `yes`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/404645
