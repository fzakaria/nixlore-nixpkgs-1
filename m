From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sat, 16 Mar 2024 06:17:19 +0000
Message-ID: <296321.rc1527111390@nixpkgs.nixlore.dev>
In-Reply-To: <296321.rc1527107855@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.rc1527107855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527111390
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
> @@ -143,5 +143,16 @@ let
>        });
>        xcbuild = xcodebuild;
>      }));
> +
> +    darwin-stubs = stdenvNoCC.mkDerivation {
> +      pname = "darwin-stubs";
> +      version = "11.0";

It does a few lines down where it symlinks the required paths.
