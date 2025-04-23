From: "gale-explores" <gale-explores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimevr: 0.13.2 -> 0.14.1
Date: Wed, 23 Apr 2025 16:53:44 +0000
Message-ID: <398432.rc2056505607@nixpkgs.nixlore.dev>
In-Reply-To: <398432.rc2056429376@nixpkgs.nixlore.dev>
References: <398432@nixpkgs.nixlore.dev> <398432.rc2056429376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398432#discussion_r2056505607
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/gui-no-git.patch b/pkgs/by-name/sl/slimevr/gui-no-git.patch
> @@ -14,8 +14,9 @@ index c9eb27be..4b3757f0 100644
>  +const commitHash = "";
>  +const versionTag = "@version@";

Changed the replace to use `src.rev` instead of `version`
