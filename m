From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/backport: Add checkboxes for acceptable and unacceptable changes
Date: Sun, 05 May 2024 04:51:07 +0000
Message-ID: <309032.rc1590207973@nixpkgs.nixlore.dev>
In-Reply-To: <309032.rc1589990674@nixpkgs.nixlore.dev>
References: <309032@nixpkgs.nixlore.dev> <309032.rc1589990674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309032#discussion_r1590207973
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -484,13 +484,15 @@ The oldest supported release (`YYMM`) can be found using
> [...]
> +
>  Here are some examples of backwards-compatible changes that are okay to backport:
>  - ✔️ New packages, modules and functions
>  - ✔️ Security fixes
>  - ✔️ Package version updates
>    - ✔️ Patch versions with fixes
> -  - ✔️ Minor versions with new functionality, but no breaking changes
> +  - ✔️ Minor versions with new functionality, verified to include no breaking changes

Instead of version, we can just say "update" to disconnect it from semantic versioning.
