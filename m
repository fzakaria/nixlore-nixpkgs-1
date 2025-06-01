From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfclient: init at 2025.2
Date: Sun, 01 Jun 2025 05:08:37 +0000
Message-ID: <410846.rc2118721426@nixpkgs.nixlore.dev>
In-Reply-To: <410846.rc2118150365@nixpkgs.nixlore.dev>
References: <410846@nixpkgs.nixlore.dev> <410846.rc2118150365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410846#discussion_r2118721426
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfclient/package.nix b/pkgs/by-name/cf/cfclient/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    pyqt6
> +    pyqt6-sip
> +    pyyaml
> +    pyzmq
> +    scipy
> +    setuptools
> +    vispy
> +  ];

not tests. so added
