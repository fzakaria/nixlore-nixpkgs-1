From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Fri, 27 Jun 2025 15:21:51 +0000
Message-ID: <418507.rc2172276539@nixpkgs.nixlore.dev>
In-Reply-To: <418507.patch.1de95f9df30b@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.patch.1de95f9df30b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2172276539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gevent-eventemitter/default.nix b/pkgs/development/python-modules/gevent-eventemitter/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    tag = "v${version}";
> +    inherit hash;
> +  };
> +
> +  dependencies = [
> +    gevent
> +  ];
> +

We probably want to run the tests https://github.com/rossengeorgiev/gevent-eventemitter
