From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci-edit: init at 51-unstable-2023-04-11
Date: Thu, 01 Feb 2024 19:01:54 +0000
Message-ID: <279127.rc1474982377@nixpkgs.nixlore.dev>
In-Reply-To: <279127.patch.c44196447fec@nixpkgs.nixlore.dev>
References: <279127@nixpkgs.nixlore.dev> <279127.patch.c44196447fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279127#discussion_r1474982377
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ci-edit/package.nix b/pkgs/by-name/ci/ci-edit/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    setuptools
> +  ];
> +
> +  postInstall = ''
> +    ln -s $out/bin/ci.py $out/bin/ci_edit

They seem to be labelling the command `we` by default upstream, but also allow their users to configure it via the install script. Do you think we should consider calling it `we` as well?
