From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] brainflow: init at 5.12.1
Date: Thu, 04 Jul 2024 01:32:33 +0000
Message-ID: <303718.rc1664967166@nixpkgs.nixlore.dev>
In-Reply-To: <303718.rc1664952190@nixpkgs.nixlore.dev>
References: <303718@nixpkgs.nixlore.dev> <303718.rc1664952190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303718#discussion_r1664967166
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brainflow/default.nix b/pkgs/development/python-modules/brainflow/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  buildInputs = [ brainflow ];
> +
> +  postInstall = ''
> +    mkdir -p "$out/lib/$(ls $out/lib)/site-packages/${brainflow.pname}/lib/"
> +    cp -Tr "${brainflow}/lib" "$out/lib/$(ls $out/lib)/site-packages/${brainflow.pname}/lib/"
> +    ls -la $out/lib/$(ls $out/lib)/site-packages/${brainflow.pname}/lib/

Whoops, must've left that in by mistake.
