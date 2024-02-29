From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Thu, 29 Feb 2024 17:26:09 +0000
Message-ID: <289642.rc1507937537@nixpkgs.nixlore.dev>
In-Reply-To: <289642.rc1507680864@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.rc1507680864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1507937537
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    description = "Messaging app for Ubuntu Touch, powered by Delta Chat core";
> +    longDescription = ''
> +      DeltaTouch is a messenger for Ubuntu Touch based on Delta Chat core.
> +      Delta Chat works over email.
> +    '';
> +    homepage = "https://codeberg.org/lk108/deltatouch";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ maintainers.link2xt ];

Added separate commit.
