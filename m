From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eg25-manager: init at 0.4.6
Date: Sat, 27 Jul 2024 00:14:52 +0000
Message-ID: <330260.rc1693703011@nixpkgs.nixlore.dev>
In-Reply-To: <330260.patch.a61d4728e890@nixpkgs.nixlore.dev>
References: <330260@nixpkgs.nixlore.dev> <330260.patch.a61d4728e890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330260#discussion_r1693703011
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/network/eg25-manager.nix b/nixos/modules/hardware/network/eg25-manager.nix
> @@ -0,0 +1,27 @@
> +{

Split this file in its own commit, with message 

```
nixos/eg25-manager: init
```
