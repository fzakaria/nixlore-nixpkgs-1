From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add aarch64-linux
Date: Tue, 14 Jan 2025 00:28:01 +0000
Message-ID: <373536.rc1913961778@nixpkgs.nixlore.dev>
In-Reply-To: <373536.rc1913884805@nixpkgs.nixlore.dev>
References: <373536@nixpkgs.nixlore.dev> <373536.rc1913884805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373536#discussion_r1913961778
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -7,23 +7,37 @@
>    writeScript,
>  }:
>  let
> +  inherit (stdenvNoCC.hostPlatform) system;
> +

Fair enough. Done.
