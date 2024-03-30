From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-outdated: init at 4.6.0
Date: Sat, 30 Mar 2024 08:53:56 +0000
Message-ID: <299787.rc1545238796@nixpkgs.nixlore.dev>
In-Reply-To: <299787.rc1544743883@nixpkgs.nixlore.dev>
References: <299787@nixpkgs.nixlore.dev> <299787.rc1544743883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299787#discussion_r1545238796
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotnet-outdated/package.nix b/pkgs/by-name/do/dotnet-outdated/package.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, fetchFromGitHub
> +, buildDotnetModule
> +, dotnetCorePackages
> +,

yes, fixed it
