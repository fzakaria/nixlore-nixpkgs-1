From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Fri, 05 Apr 2024 16:41:40 +0000
Message-ID: <298048.rc1553987080@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1553620503@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1553620503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1553987080
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    license = licenses.bsd2;
> +    # The platforms on that the Limine binary (helper tools) can run, not
> +    # necessarily the platforms for that bootable images can be created.
> +    platforms = platforms.unix;
> +    maintainers = [
> +      maintainers._48cf
> +      maintainers.phip1611
> +    ];

Multiline is ok. I just suggested to reduce the `maintainers` repetition which isn't too fatal at two occurrences.
