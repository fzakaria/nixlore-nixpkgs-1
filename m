From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ferretdb: 1.16.0 -> 1.17.0
Date: Mon, 18 Dec 2023 23:12:28 +0000
Message-ID: <275286.rc1430739249@nixpkgs.nixlore.dev>
In-Reply-To: <275286.patch.e8130ad55e36@nixpkgs.nixlore.dev>
References: <275286@nixpkgs.nixlore.dev> <275286.patch.e8130ad55e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275286#discussion_r1430739249
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/ferretdb/default.nix b/pkgs/servers/nosql/ferretdb/default.nix
> @@ -6,21 +6,21 @@
>  
>  buildGo121Module rec {

go 1.21 is default, this can be changed to `buildGoModule`
