From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: add patches for CVE-2023-40889 & CVE-2023-40890
Date: Sat, 18 Nov 2023 07:56:27 +0000
Message-ID: <268192.rc1398124447@nixpkgs.nixlore.dev>
In-Reply-To: <268192.rc1398040140@nixpkgs.nixlore.dev>
References: <268192@nixpkgs.nixlore.dev> <268192.rc1398040140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268192#discussion_r1398124447
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
> @@ -1,6 +1,7 @@
>  { stdenv
>  , lib
>  , fetchFromGitHub
> +, fetchpatch

Will probably need it when upstream adds more patches but takes some time to do the release (I am moderately optimistic, I guess)…
