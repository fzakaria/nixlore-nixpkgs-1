From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs*: fix test failure on darwin on latest MacOS 15.4
Date: Tue, 08 Apr 2025 13:29:53 +0000
Message-ID: <396958.rc2033199818@nixpkgs.nixlore.dev>
In-Reply-To: <396958.patch.9674c1f688d1@nixpkgs.nixlore.dev>
References: <396958@nixpkgs.nixlore.dev> <396958.patch.9674c1f688d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396958#discussion_r2033199818
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
> @@ -1,4 +1,5 @@
>  {
> +  stdenv,

```suggestion
```
