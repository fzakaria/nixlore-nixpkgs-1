From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-outdated: init at 4.6.0
Date: Fri, 29 Mar 2024 18:10:42 +0000
Message-ID: <299787.rc1544743883@nixpkgs.nixlore.dev>
In-Reply-To: <299787.patch.9fc370d8ad0a@nixpkgs.nixlore.dev>
References: <299787@nixpkgs.nixlore.dev> <299787.patch.9fc370d8ad0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299787#discussion_r1544743883
X-GitHub-Login: corngood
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

Is this trailing `,` a typo?
