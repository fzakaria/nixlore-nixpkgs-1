From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certdump: mark broken on aarch64-darwin
Date: Sat, 13 Jul 2024 21:40:32 +0000
Message-ID: <326931.rc1676953422@nixpkgs.nixlore.dev>
In-Reply-To: <326931.patch.7360a278bc23@nixpkgs.nixlore.dev>
References: <326931@nixpkgs.nixlore.dev> <326931.patch.7360a278bc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326931#discussion_r1676953422
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/certdump/default.nix b/pkgs/tools/security/certdump/default.nix
> @@ -2,7 +2,7 @@
>  , buildDotnetModule
>  , fetchFromGitHub
>  , dotnetCorePackages
> -, callPackage

Unused variable.
