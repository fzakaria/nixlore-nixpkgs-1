From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Fri, 05 Apr 2024 13:30:29 +0000
Message-ID: <298048.rc1553643887@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1553620503@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1553620503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1553643887
X-GitHub-Login: phip1611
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

Can you please explain why you prefer this style?

Personally, and many other (non Nix) projects prefer multiline because this
way you don't pollute `git blame` when adding or removing something
