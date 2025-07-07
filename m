From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: populate `arch` and `platform` for more node packages
Date: Mon, 07 Jul 2025 12:53:51 +0000
Message-ID: <422938.rc2189992505@nixpkgs.nixlore.dev>
In-Reply-To: <422938.patch.b3daf8c3a5d9@nixpkgs.nixlore.dev>
References: <422938@nixpkgs.nixlore.dev> <422938.patch.b3daf8c3a5d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422938#discussion_r2189992505
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -70,30 +70,6 @@ let
>        "freebsd"
>      else
>        throw "unsupported os ${platform.uname.system}";
> -  destCPU =

`destOS` above should also be incorporated?
