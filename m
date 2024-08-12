From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire-pulse gets killed whenever something tries to use it
Date: Mon, 12 Aug 2024 13:47:22 +0000
Message-ID: <334140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334140
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The title says everything, by "whenever something tries to use it", I mean when something tries to play audio, or query data (eg.: control programs like pavucontrol or pulsemixer).

### Steps To Reproduce

I have no idea, I haven't opened an issue, because with my luck, this could have been one of a kind, but I found someone else who has this.

### Expected behavior

Pipewire-pulse and applications that use the pulse backend work fine.

### Additional context

Dmesg doesn't contain any messages about the OOM killer being the culprit. 

Is there any way to figure out what's killing it?

### Notify maintainers

@K900 (I know you've tried to help, but tagging nonetheless)

### Metadata


```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.3, NixOS, 24.11 (Vicuna), 24.11.20240812.9fa5c97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-rc1`
 - nixpkgs: `/nix/store/vsrna35znxh8phnf7xywxqw3il9201kw-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334140
