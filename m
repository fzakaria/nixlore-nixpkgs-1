From: "RichardJActon" <RichardJActon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ia-writer-mono: init at 0-unstable-2023-06-16
Date: Sun, 13 Jul 2025 21:05:24 +0000
Message-ID: <424810.rc2203523282@nixpkgs.nixlore.dev>
In-Reply-To: <424810.rc2203434120@nixpkgs.nixlore.dev>
References: <424810@nixpkgs.nixlore.dev> <424810.rc2203434120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424810#discussion_r2203523282
X-GitHub-Login: RichardJActon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/ia-writer-mono/package.nix b/pkgs/by-name/ia/ia-writer-mono/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "iA Writer Mono Typeface";
> +    homepage = "https://ia.net/topics/in-search-of-the-perfect-writing-font";
> +    license = licenses.ofl;
> +    platforms = platforms.all;
> +    maintainers = [ ];

Thanks for the review @acid-bong. Given that the other two font packages in this family appear to be orphaned and behind the upstream repo do you think it would be a good idea for me to update them and become their maintainer in a separate PR?
