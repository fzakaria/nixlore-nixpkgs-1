From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hilbish: 2.3.2 -> 2.3.3
Date: Mon, 04 Nov 2024 18:41:01 +0000
Message-ID: <353572.rc1828215112@nixpkgs.nixlore.dev>
In-Reply-To: <353572.patch.57b696fa7d98@nixpkgs.nixlore.dev>
References: <353572@nixpkgs.nixlore.dev> <353572.patch.57b696fa7d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353572#discussion_r1828215112
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/hilbish/default.nix b/pkgs/shells/hilbish/default.nix
> @@ -2,19 +2,19 @@
>  
>  buildGoModule rec {
>    pname = "hilbish";
> -  version = "2.3.2";
> +  version = "2.3.2-unstable-11-04-2024";

```suggestion
  version = "2.3.2-unstable-2024-11-04";
```
