From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: use go 1.20, 1.21 is too new
Date: Fri, 27 Oct 2023 20:08:03 +0000
Message-ID: <263841.rc1375001413@nixpkgs.nixlore.dev>
In-Reply-To: <263841.rc1374996861@nixpkgs.nixlore.dev>
References: <263841@nixpkgs.nixlore.dev> <263841.rc1374996861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263841#discussion_r1375001413
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
> @@ -1,11 +1,11 @@
>  { lib
>  , stdenv
> -, buildGoModule
> +, buildGo120Module # https://github.com/cloudflare/cloudflared/issues/1054

Fixed!
