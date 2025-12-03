From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Wed, 03 Dec 2025 08:20:12 +0000
Message-ID: <409110.rc2584083247@nixpkgs.nixlore.dev>
In-Reply-To: <409110.patch.29e390740cc6@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev> <409110.patch.29e390740cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#discussion_r2584083247
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -193,129 +123,51 @@
> [...]
>    # SourceForge
>    sourceforge = [
>      "https://downloads.sourceforge.net/"
> -    "https://prdownloads.sourceforge.net/"
> -    "https://netcologne.dl.sourceforge.net/sourceforge/"
> -    "https://versaweb.dl.sourceforge.net/sourceforge/"
> -    "https://freefr.dl.sourceforge.net/sourceforge/"
> -    "https://osdn.dl.sourceforge.net/sourceforge/"

`master.dl.sourceforge.net` is a mirror that my `wget` finds out.

https://github.com/user-attachments/assets/3429d35b-a342-4f4a-9b4b-a5e4f298a297
