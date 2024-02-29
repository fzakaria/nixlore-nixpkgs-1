From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Thu, 29 Feb 2024 14:30:52 +0000
Message-ID: <289642.rc1507680864@nixpkgs.nixlore.dev>
In-Reply-To: <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.patch.1d093cb42658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1507680864
X-GitHub-Login: OPNA2608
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

```suggestion
    maintainers = with maintainers; [ link2xt ];
```

And please preceed the init with a separate commit that adds you to [`/maintainers/maintainers-list.nix`](https://github.com/NixOS/nixpkgs/blob/9d64752753ec04998437b1a3ca57d27b66c47891/maintainers/maintainer-list.nix). Read the comment at the top of that file for notes on how to do it.
