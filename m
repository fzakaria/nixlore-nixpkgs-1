From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigment: init at 0.5.0
Date: Sun, 22 Jun 2025 08:19:41 +0000
Message-ID: <418893.rc2160261230@nixpkgs.nixlore.dev>
In-Reply-To: <418893.patch.930403b7deef@nixpkgs.nixlore.dev>
References: <418893@nixpkgs.nixlore.dev> <418893.patch.930403b7deef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418893#discussion_r2160261230
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigment/package.nix b/pkgs/by-name/pi/pigment/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  buildInputs = [
> +    gtk4
> +    libadwaita
> +  ];
> +
> +  dontWrapGApps = true;
> +  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];

Are these lines required?
