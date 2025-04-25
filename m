From: "lordkekz" <lordkekz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncthing: Add option to read apiKey from file
Date: Fri, 25 Apr 2025 12:57:15 +0000
Message-ID: <401745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401745
X-GitHub-Login: lordkekz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

There is currently no way to set syncthing's `apiKey` without leaking it to the Nix store.

It is possible to set an api key using `services.syncthing.settings.gui.apiKey` but it is not possible to read the key from a file.
I would prefer to read the key from a file which could be securely generated using tools like sops-nix or agenix.

### Steps to reproduce

N/A

### Expected behaviour

There should be an option which reads the apiKey from a file when the syncthing configuration is applied.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Similar issue is https://github.com/NixOS/nixpkgs/issues/85336 which requests a file option for the gui password (not API key), which looks to become solved in https://github.com/NixOS/nixpkgs/pull/290485.

I think I could also fix this issue myself, but I don't have time right now so I'm creating it first for future reference.

### System metadata

N/A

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401745
