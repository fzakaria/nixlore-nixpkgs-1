From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Sun, 05 Jan 2025 21:24:13 +0000
Message-ID: <364094.rc1903342137@nixpkgs.nixlore.dev>
In-Reply-To: <364094.rc1879225054@nixpkgs.nixlore.dev>
References: <364094@nixpkgs.nixlore.dev> <364094.rc1879225054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364094#discussion_r1903342137
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "ant";
>    version = "1.10.15";
>  
> +  buildInputs = [ jre ];

I think the distinction usually is the fact that jre may be overridden to be run on a different java version than it was built on (why tho) or it can be overridden with a minimal java.
Though I doubt many people would care, so I guess we don't have to care either.
