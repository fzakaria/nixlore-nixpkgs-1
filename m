From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: add patches for CVE-2023-40889 & CVE-2023-40890
Date: Sat, 18 Nov 2023 11:27:20 +0000
Message-ID: <268192.rc1398192565@nixpkgs.nixlore.dev>
In-Reply-To: <268192.rc1398040140@nixpkgs.nixlore.dev>
References: <268192@nixpkgs.nixlore.dev> <268192.rc1398040140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268192#discussion_r1398192565
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
> @@ -1,6 +1,7 @@
>  { stdenv
>  , lib
>  , fetchFromGitHub
> +, fetchpatch

Damnit I'm always doing this.
