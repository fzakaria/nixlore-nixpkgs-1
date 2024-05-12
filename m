From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glance: init at 0.3.0
Date: Sun, 12 May 2024 11:04:33 +0000
Message-ID: <310955.rc1597613315@nixpkgs.nixlore.dev>
In-Reply-To: <310955.rc1597550929@nixpkgs.nixlore.dev>
References: <310955@nixpkgs.nixlore.dev> <310955.rc1597550929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310955#discussion_r1597613315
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

why not change than when/if it doesn't match? you would have to make a change to this if the repo name change anyway, so i don't get the justification for it being an anti-pattern.
