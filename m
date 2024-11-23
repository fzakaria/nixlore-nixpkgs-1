From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Sat, 23 Nov 2024 21:48:17 +0000
Message-ID: <320396.rc1855274626@nixpkgs.nixlore.dev>
In-Reply-To: <320396.rc1853635016@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev> <320396.rc1853635016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1855274626
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    tor
> +    zenity
> +  ];
> +in
> +flutter.buildFlutterApplication rec {
> +  pname = "cwtch-ui";
> +  version = "1.15.1";
> +  src = fetchgit {

Would be a good idea to document that then
