From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: update patch URL
Date: Sat, 11 Jan 2025 19:41:15 +0000
Message-ID: <272640.rc1912189556@nixpkgs.nixlore.dev>
In-Reply-To: <272640.patch.ab3f8547cbdd@nixpkgs.nixlore.dev>
References: <272640@nixpkgs.nixlore.dev> <272640.patch.ab3f8547cbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272640#discussion_r1912189556
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
> @@ -25,7 +25,7 @@ in {
>  
>    patches = [
>      (fetchurl {
> -      url = "https://ftp.suse.com/pub/people/sbrabec/bzip2/for_downstream/bzip2-1.0.6.2-autoconfiscated.patch";
> +      url = "ftp://ftp.suse.com/pub/people/sbrabec/bzip2/for_downstream/bzip2-1.0.6.2-autoconfiscated.patch";

I can't get the file using this url. Does `fetchurl` really support the `ftp://` scheme?
