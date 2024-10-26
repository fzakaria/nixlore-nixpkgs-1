From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Sat, 26 Oct 2024 12:19:21 +0000
Message-ID: <350085.rc1817841796@nixpkgs.nixlore.dev>
In-Reply-To: <350085.rc1817833673@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev> <350085.rc1817833673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#discussion_r1817841796
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -351,14 +363,6 @@ in
> [...]
> -        StateDirectory = [
> -          "transmission"
> -          "transmission/${settingsDir}"
> -          "transmission/${incompleteDir}"
> -          "transmission/${downloadsDir}"
> -          "transmission/${watchDir}"
> -        ];
> -        StateDirectoryMode = mkDefault 750;

I see. Well IMO this entire module deserves a rewrite, but that's a lot of effort, so the latest commit should be fine.
