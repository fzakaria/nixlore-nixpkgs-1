From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elia: init at 1.9.0
Date: Sun, 16 Jun 2024 16:01:21 +0000
Message-ID: <317782.rc1641910840@nixpkgs.nixlore.dev>
In-Reply-To: <317782.rc1641648388@nixpkgs.nixlore.dev>
References: <317782@nixpkgs.nixlore.dev> <317782.rc1641648388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317782#discussion_r1641910840
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elia/package.nix b/pkgs/by-name/el/elia/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "elia";
> +  version = "1.7.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "darrenburns";
> +    repo = "elia";
> +    rev = version;

Thanks, I've made all of the relevant changes but it seems the package will not be able to build until this is merged [darrenburns/elia#47](https://github.com/darrenburns/elia/pull/47), due to the version of the textual dependency
