From: "weirdrock" <weirdrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Fri, 27 Jun 2025 18:24:24 +0000
Message-ID: <418507.rc2172633665@nixpkgs.nixlore.dev>
In-Reply-To: <418507.rc2172275348@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.rc2172275348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2172633665
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gevent-eventemitter/default.nix b/pkgs/development/python-modules/gevent-eventemitter/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "rossengeorgiev";
> +    repo = "gevent-eventemitter";
> +    tag = "v${version}";
> +    inherit hash;
> +  };

Nevermind, now I remember why I did that
