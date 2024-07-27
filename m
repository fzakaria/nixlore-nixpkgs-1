From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Sat, 27 Jul 2024 19:50:44 +0000
Message-ID: <330477.rc1694010067@nixpkgs.nixlore.dev>
In-Reply-To: <330477.rc1694009742@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev> <330477.rc1694009742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#discussion_r1694010067
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volk/package.nix b/pkgs/by-name/vo/volk/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "volk";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-R1FT5sbl0fAAl6YIX5aD5CiQ/AjZkCSDPPQPiuy4WBY=";
> +    fetchSubmodules = true;
> +  };
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/gnuradio/volk/commit/e46771a739658b5483c25ee1203587bf07468c4d.patch";

> lost a comment here. is this patch still needed?

I forgot to comment, this patch is a different patch: https://github.com/gnuradio/volk/pull/766 .
