From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glance: init at 0.3.0
Date: Sun, 12 May 2024 12:14:15 +0000
Message-ID: <310955.rc1597625484@nixpkgs.nixlore.dev>
In-Reply-To: <310955.rc1597550929@nixpkgs.nixlore.dev>
References: <310955@nixpkgs.nixlore.dev> <310955.rc1597550929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310955#discussion_r1597625484
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glance/package.nix b/pkgs/by-name/gl/glance/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "glance";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "glanceapp";
> +    repo = pname;

@ehmry would doing it more like [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/re/reaction/package.nix) be preferred?
