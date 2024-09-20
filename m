From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] previewqt: adopt and modernize
Date: Fri, 20 Sep 2024 14:17:30 +0000
Message-ID: <342586.rc1768717930@nixpkgs.nixlore.dev>
In-Reply-To: <342586.rc1763711962@nixpkgs.nixlore.dev>
References: <342586@nixpkgs.nixlore.dev> <342586.rc1763711962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342586#discussion_r1768717930
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/previewqt/package.nix b/pkgs/by-name/pr/previewqt/package.nix
> @@ -1,64 +1,98 @@
> [...]
> +      libarchive
> +      libdevil
> +      libraw
> +      mpv
> +      resvg
> +      vips
> +    ]
> +    ++ [

I see a `[ ... ] ++ [ ... ]`, there is no `with x;`
