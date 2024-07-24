From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinit: init at 2.1.1
Date: Wed, 24 Jul 2024 08:18:43 +0000
Message-ID: <329113.rc1689349018@nixpkgs.nixlore.dev>
In-Reply-To: <329113.rc1689340727@nixpkgs.nixlore.dev>
References: <329113@nixpkgs.nixlore.dev> <329113.rc1689340727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329113#discussion_r1689349018
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinit/package.nix b/pkgs/by-name/pi/pinit/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    libgee
> +  ];
> +
> +  meta = {
> +    description = "Pin portable apps to the launcher";
> +    homepage = "https://github.com/ryonakano/pinit";
> +    license = with lib.licenses; [ gpl3Plus cc0 ];
> +    mainProgram = "com.github.ryonakano.pinit";

Yes, some gtk developers like this rdns style

```
=> tree ./result/bin
./result/bin
└── com.github.ryonakano.pinit
```
