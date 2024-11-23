From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Sat, 23 Nov 2024 16:05:58 +0000
Message-ID: <320396.rc1855218039@nixpkgs.nixlore.dev>
In-Reply-To: <320396.rc1853635016@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev> <320396.rc1853635016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1855218039
X-GitHub-Login: gmacon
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

I tried that initially but it didn't work. The conclusion I drew at that time was that this particular Gitea instance has archive downloads disabled, so you have to speak the Git protocol to get the code.
