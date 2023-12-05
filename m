From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-interfaces.target
Date: Tue, 05 Dec 2023 20:10:52 +0000
Message-ID: <272169.rc1416225277@nixpkgs.nixlore.dev>
In-Reply-To: <272169.patch.9e2cd6f8728c@nixpkgs.nixlore.dev>
References: <272169@nixpkgs.nixlore.dev> <272169.patch.9e2cd6f8728c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272169#discussion_r1416225277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -27,6 +27,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
> 
> +- `network-interfaces.target` has been removed.

```suggestion
- The legacy and long deprecated systemd target `network-interfaces.target` has been removed.
```
