From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] little_boxes: init at 1.10.0
Date: Wed, 20 Mar 2024 01:42:55 +0000
Message-ID: <296973.rc1531434444@nixpkgs.nixlore.dev>
In-Reply-To: <296973.rc1529076231@nixpkgs.nixlore.dev>
References: <296973@nixpkgs.nixlore.dev> <296973.rc1529076231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296973#discussion_r1531434444
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/little_boxes/package.nix b/pkgs/by-name/li/little_boxes/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-Quh09K5meiA39ih/orJWF2WfkuZdymxub1dZvns/q3E=";
> +  };
> +
> +  cargoVendorDir = "vendor";
> +
> +  # Install manpages/completions
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''

Well, let's move on, then.
