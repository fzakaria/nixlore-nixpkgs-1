From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-agent: waagent.conf is hardcoded
Date: Wed, 06 Dec 2023 12:11:48 +0000
Message-ID: <272460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272460
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nixos/modules/virtualisation/azure-agent.nix` currently configures a `/etc/waagent.conf` file with some hard-coded options.
It should probably be made overridable, probably by adopting [RFC42](https://github.com/NixOS/rfcs/blob/45b76f20add8d7e0e1d0bc0eed9357b067c899a6/rfcs/0042-config-option.md).

While at it, we should probably compare the config with [other distros](https://github.com/coreos/coreos-overlay/blob/master/app-emulation/wa-linux-agent/files/waagent.conf), and see what defaults make sense for us.

### Notify maintainers

@asmundo @Atry 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272460
