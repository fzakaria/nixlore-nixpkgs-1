From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: update homepage
Date: Wed, 03 Apr 2024 16:56:32 +0000
Message-ID: <301063.rc1550115901@nixpkgs.nixlore.dev>
In-Reply-To: <301063.rc1549244171@nixpkgs.nixlore.dev>
References: <301063@nixpkgs.nixlore.dev> <301063.rc1549244171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301063#discussion_r1550115901
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdadm/default.nix b/pkgs/os-specific/linux/mdadm/default.nix
> @@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "Programs for managing RAID arrays under Linux";
> -    homepage = "http://neil.brown.name/blog/mdadm";
> +    homepage = "https://git.kernel.org/pub/scm/utils/mdadm/mdadm.git";

> I generally expect a homepage to at least contain a link to the source code. This looks more like a general RAID wiki.

(We are covering your needs here: https://github.com/NixOS/nixpkgs/issues/293838)
