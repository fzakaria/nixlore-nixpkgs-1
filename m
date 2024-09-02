From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Mon, 02 Sep 2024 16:13:18 +0000
Message-ID: <321599.rc1741106703@nixpkgs.nixlore.dev>
In-Reply-To: <321599.rc1740193773@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.rc1740193773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1741106703
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    stdenv.cc.cc
> +  ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +    tar -xf $src
> +    runHook postUnpack
> +  '';

Oh you are right. Which of the two would be the preferred approach (if there is one)?
