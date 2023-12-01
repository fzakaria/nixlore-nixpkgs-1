From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doge: move to pkgs/by-name & 3.5.0 -> 3.6.0 & add patch adding a small doge
Date: Fri, 01 Dec 2023 12:25:28 +0000
Message-ID: <267244.rc1412044679@nixpkgs.nixlore.dev>
In-Reply-To: <267244.patch.a336d0190cb0@nixpkgs.nixlore.dev>
References: <267244@nixpkgs.nixlore.dev> <267244.patch.a336d0190cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267244#discussion_r1412044679
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doge/package.nix b/pkgs/by-name/do/doge/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    })
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/Olivia5k/doge";
> +    description = "wow very terminal doge";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [Gonzih quantenzitrone];

```suggestion
    maintainers = with lib.maintainers; [ Gonzih quantenzitrone ];
```
