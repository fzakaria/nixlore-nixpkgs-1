From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Sun, 05 Jan 2025 21:17:32 +0000
Message-ID: <364094.rc1903341298@nixpkgs.nixlore.dev>
In-Reply-To: <364094.rc1879225054@nixpkgs.nixlore.dev>
References: <364094@nixpkgs.nixlore.dev> <364094.rc1879225054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364094#discussion_r1903341298
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "ant";
>    version = "1.10.15";
>  
> +  buildInputs = [ jre ];

Isn’t `jre` the same as `jdk` these days?
