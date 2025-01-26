From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.connected-components-3d: init at 3.22.0
Date: Sun, 26 Jan 2025 19:29:27 +0000
Message-ID: <376480.rc1929856722@nixpkgs.nixlore.dev>
In-Reply-To: <376480.rc1929787719@nixpkgs.nixlore.dev>
References: <376480@nixpkgs.nixlore.dev> <376480.rc1929787719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376480#discussion_r1929856722
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connected-components-3d/default.nix b/pkgs/development/python-modules/connected-components-3d/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Connected components on discrete and continuous multilabel 3D & 2D images";
> +    homepage = "https://github.com/seung-lab/connected-components-3d";
> +    changelog = "https://github.com/seung-lab/connected-components-3d/releases/tag/${version}";
> +    license = licenses.lgpl3Plus;
> +    maintainers = with maintainers; [ bcdarwin ];
> +  };

Done.
