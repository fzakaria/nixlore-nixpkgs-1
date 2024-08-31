From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] (deprecated) stardrop: init at 1.2.1
Date: Sat, 31 Aug 2024 23:21:00 +0000
Message-ID: <338661.rc1739933041@nixpkgs.nixlore.dev>
In-Reply-To: <338661.patch.b8295fd607b8@nixpkgs.nixlore.dev>
References: <338661@nixpkgs.nixlore.dev> <338661.patch.b8295fd607b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338661#discussion_r1739933041
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardrop/patches/csproj-for-nix.patch b/pkgs/by-name/st/stardrop/patches/csproj-for-nix.patch

No reason for this to be in its own folder. Move it to `../`.
