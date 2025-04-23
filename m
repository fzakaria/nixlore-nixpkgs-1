From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimevr: 0.13.2 -> 0.14.1
Date: Wed, 23 Apr 2025 16:22:28 +0000
Message-ID: <398432.rc2056429376@nixpkgs.nixlore.dev>
In-Reply-To: <398432.patch.ae1cd58922b1@nixpkgs.nixlore.dev>
References: <398432@nixpkgs.nixlore.dev> <398432.patch.ae1cd58922b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398432#discussion_r2056429376
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/gui-no-git.patch b/pkgs/by-name/sl/slimevr/gui-no-git.patch
> @@ -14,8 +14,9 @@ index c9eb27be..4b3757f0 100644
>  +const commitHash = "";
>  +const versionTag = "@version@";

I just noticed, this is missing the `v` prefix because the version we give is just the semver, should we add it?
