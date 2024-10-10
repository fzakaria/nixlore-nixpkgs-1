From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotly: disable checks on darwin, unbreak
Date: Thu, 10 Oct 2024 00:49:19 +0000
Message-ID: <347567.rc1794429372@nixpkgs.nixlore.dev>
In-Reply-To: <347567.patch.31a40d3b346f@nixpkgs.nixlore.dev>
References: <347567@nixpkgs.nixlore.dev> <347567.patch.31a40d3b346f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347567#discussion_r1794429372
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,

```suggestion
```
