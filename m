From: "rimmington" <rimmington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad service provides different (incompatible) versions for daemon and cli
Date: Sat, 07 Dec 2024 03:43:29 +0000
Message-ID: <336101.c2524847990@nixpkgs.nixlore.dev>
In-Reply-To: <336101@nixpkgs.nixlore.dev>
References: <336101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336101#issuecomment-2524847990
X-GitHub-Login: rimmington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing this issue, NixOS 24.11 `4dc2fc4e62dbf62b84132fe526356fbac7b03541`:

```
$ mullvad version
Current version       : 2024.6
mullvad-daemon version: 2024.7
Is supported          : true
Suggested upgrade     : 2024.8
Latest stable version : 2024.8
```

Fortunately the two versions I have are compatible in that they can talk to each other, but the GUI complains "App out of sync".

There are [two](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/applications/networking/mullvad-vpn/default.nix) different [versions](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/applications/networking/mullvad/mullvad.nix) of Mullvad in Nixpkgs, [as noted in this comment](https://github.com/NixOS/nixpkgs/pull/340829#issuecomment-2351597731).
