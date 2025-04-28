From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Mon, 28 Apr 2025 12:19:48 +0000
Message-ID: <402086.rc2063540851@nixpkgs.nixlore.dev>
In-Reply-To: <402086.rc2063525586@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev> <402086.rc2063525586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#discussion_r2063540851
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -0,0 +1,83 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  gradle,
> +  temurin-bin-21,

Yes, I saw that - usually upstream specifies whatever JDK works, but doesn't really care. Though in this case it looks like a real mess to patch out so I suppose it's okay.
