From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opengfw: init at 0.4.0 (+NixOS module)
Date: Fri, 21 Jun 2024 10:24:50 +0000
Message-ID: <290008.rc1648769555@nixpkgs.nixlore.dev>
In-Reply-To: <290008.patch.acc3e4e67816@nixpkgs.nixlore.dev>
References: <290008@nixpkgs.nixlore.dev> <290008.patch.acc3e4e67816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290008#discussion_r1648769555
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengfw/package.nix b/pkgs/by-name/op/opengfw/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +      It's time to give power to the people and democratize censorship.
> +      Bring the thrill of cyber-sovereignty right into your home router
> +      and start filtering like a pro - you too can play Big Brother.
> +    '';
> +    homepage = "https://gfw.dev/";
> +    license = licenses.mpl20;
> +    platforms = platforms.linux;
> +    maintainers = with lib.maintainers; [ eum3l ];

if you will continue using `with lib` at the top level

```suggestion
    maintainers = with maintainers; [ eum3l ];
```
