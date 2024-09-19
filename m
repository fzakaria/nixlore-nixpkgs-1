From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isync: 1.4.4 -> 1.5.0
Date: Thu, 19 Sep 2024 12:08:44 +0000
Message-ID: <331813.rc1766716478@nixpkgs.nixlore.dev>
In-Reply-To: <331813.patch.0d0de679ced9@nixpkgs.nixlore.dev>
References: <331813@nixpkgs.nixlore.dev> <331813.patch.0d0de679ced9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331813#discussion_r1766716478
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
> @@ -6,22 +6,17 @@
> [...]
> -  version = "1.4.4";
> +  version = "1.5.0";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/isync/${pname}-${version}.tar.gz";
> -    sha256 = "1zq0wwvmqsl9y71546dr0aygzn9gjjfiw19hlcq87s929y4p6ckw";
> +    url = "mirror://sourceforge/isync/isync-${finalAttrs.version}.tar.gz";
> +    sha256 = "oMgeEJOHvyedoWFFMQM5nneUav7PXFH5QTxedzVX940=";

Please change this to `hash = "sha256-11111111762490922d0fe8a16ec288c7cba97abbaf8=";` (or whatever the proper SRI hash is).
