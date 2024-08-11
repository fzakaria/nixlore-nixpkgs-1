From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: Make programs.chromium.enable install chromium
Date: Sun, 11 Aug 2024 23:29:19 +0000
Message-ID: <333240.rc1713078673@nixpkgs.nixlore.dev>
In-Reply-To: <333240.patch.93b6400ff557@nixpkgs.nixlore.dev>
References: <333240@nixpkgs.nixlore.dev> <333240.patch.93b6400ff557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333240#discussion_r1713078673
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -19,6 +19,8 @@ in
>      programs.chromium = {
>        enable = lib.mkEnableOption "{command}`chromium` policies";

That's changing the behaviour of this module, so this option description should also have been updated.
