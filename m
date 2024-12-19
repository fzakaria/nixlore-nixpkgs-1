From: "Orbsa" <Orbsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noita-entangled-worlds: init at 0.32.5
Date: Thu, 19 Dec 2024 01:41:51 +0000
Message-ID: <365769.rc1891027535@nixpkgs.nixlore.dev>
In-Reply-To: <365769.rc1890995447@nixpkgs.nixlore.dev>
References: <365769@nixpkgs.nixlore.dev> <365769.rc1890995447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365769#discussion_r1891027535
X-GitHub-Login: Orbsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noita-entangled-worlds/package.nix b/pkgs/by-name/no/noita-entangled-worlds/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +  buildInputs = [
> +    steam-run
> +  ];
> +  unpackPhase = ''
> +    mkdir source
> +    unzip $src -d source
> +  '';

That worked like a charm. Very cool. Thanks!
