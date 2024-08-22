From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Thu, 22 Aug 2024 21:59:07 +0000
Message-ID: <336611.rc1727970132@nixpkgs.nixlore.dev>
In-Reply-To: <336611.r2255868472@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev> <336611.r2255868472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1727970132
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -52,7 +52,26 @@ lib.makeOverridable(
>              rm -rf .signature.p7s
>            '';
>  
> +          preInstall = ''

This impacts a lot of packages, so it should be a separate commit.
