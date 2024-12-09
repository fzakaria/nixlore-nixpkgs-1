From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix cross eval issues
Date: Mon, 09 Dec 2024 19:00:58 +0000
Message-ID: <362546.rc1876523337@nixpkgs.nixlore.dev>
In-Reply-To: <362546.patch.d9323ae92d3a@nixpkgs.nixlore.dev>
References: <362546@nixpkgs.nixlore.dev> <362546.patch.d9323ae92d3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362546#discussion_r1876523337
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frr/package.nix b/pkgs/by-name/fr/frr/package.nix
> @@ -81,9 +81,6 @@
>  , ospfApi ? true
>  }:
>  
> -lib.warnIf (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform))

If explicitly enabling `snmpSupport`, does the build fail or is the feature silently disabled?
