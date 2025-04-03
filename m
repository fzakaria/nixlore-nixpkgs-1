From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] various: fix missing libX11 after SDL2 replacement
Date: Thu, 03 Apr 2025 01:25:34 +0000
Message-ID: <395499.rc2025855075@nixpkgs.nixlore.dev>
In-Reply-To: <395499.patch.dbd2e5bed5c8@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev> <395499.patch.dbd2e5bed5c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499#discussion_r2025855075
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wargus/stratagus.nix b/pkgs/by-name/wa/wargus/stratagus.nix
> @@ -4,10 +4,10 @@
>    fetchFromGitHub,
>    cmake,
>    pkg-config,
> -  makeWrapper,

Unused attribute?
