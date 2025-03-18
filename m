From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: proxmoxLXC
Date: Tue, 18 Mar 2025 09:46:39 +0000
Message-ID: <390908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390908
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

At the wiki I found 2 pages which are about LXC containers at Proxmox. ([Here](https://nixos.wiki/wiki/Proxmox_Virtual_Environment#Privileged_LXCs) and [here](https://nixos.wiki/wiki/Proxmox_Linux_Container)).
They mentioned the options `proxmoxLXC.privileged` and `proxmoxLXC.manageNetwork`. I can't find they via the [options search](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=proxmox).
I can find documentation via the [nix file](https://github.com/NixOS/nixpkgs/blob/be401f742b1939039066fad0aa4940e84a8ee8a9/nixos/modules/virtualisation/proxmox-lxc.nix) too,

### Proposed solution

```markdown
I'm able to find this (and all the other Proxmox related) options via the options search.
Especially the 'proxmoxLXC.manageNetwork' option is unclear: should the LXC managed by Proxmox? Should it managed by NixOS?
```

### Notify maintainers

I only found the file mentioned above, there aren't any maintainers listed, sorry.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390908
