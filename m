From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textpieces: apply patch to fix build
Date: Sat, 13 Apr 2024 23:31:04 +0000
Message-ID: <298722.rc1564317600@nixpkgs.nixlore.dev>
In-Reply-To: <298722.patch.5ebe96dfd577@nixpkgs.nixlore.dev>
References: <298722@nixpkgs.nixlore.dev> <298722.patch.5ebe96dfd577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298722#discussion_r1564317600
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/textpieces/default.nix b/pkgs/tools/text/textpieces/default.nix
> @@ -61,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
>      pythonEnv
>    ];

```suggestion
 # https://github.com/liferooter/textpieces/issues/130
```
