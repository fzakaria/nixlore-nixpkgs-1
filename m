From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pixel-ring: init at 0.1.0
Date: Thu, 16 Nov 2023 05:13:25 +0000
Message-ID: <267534.rc1395158330@nixpkgs.nixlore.dev>
In-Reply-To: <267534.patch.7618e17108bc@nixpkgs.nixlore.dev>
References: <267534@nixpkgs.nixlore.dev> <267534.patch.7618e17108bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267534#discussion_r1395158330
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pixel-ring/default.nix b/pkgs/development/python-modules/pixel-ring/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  doCheck = false; # no tests
> +
> +  meta = with lib; {
> +    description = "RGB LED library for ReSpeaker 4 Mic Array, ReSpeaker V2 & ReSpeaker USB 6+1 Mic Array";
> +    homepage = "https://github.com/respeaker/pixel_ring/tree/master";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Only;
```
I guess.
