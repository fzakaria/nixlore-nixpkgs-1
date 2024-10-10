From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] git: 2.46.0 -> 2.47.0
Date: Thu, 10 Oct 2024 02:08:43 +0000
Message-ID: <347274.rc1794469880@nixpkgs.nixlore.dev>
In-Reply-To: <347274.patch.69fc5d93a58b@nixpkgs.nixlore.dev>
References: <347274@nixpkgs.nixlore.dev> <347274.patch.69fc5d93a58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347274#discussion_r1794469880
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
> @@ -1,48 +1,91 @@
> [...]
>  
>  assert osxkeychainSupport -> stdenv.hostPlatform.isDarwin;
>  assert sendEmailSupport -> perlSupport;
>  assert svnSupport -> perlSupport;
>  
>  let
> -  version = "2.46.0";
> +  version = "2.47.0";

The version at `staging` has moved to 2.46.2:
- https://github.com/NixOS/nixpkgs/pull/344393
