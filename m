From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminal-toys: init at 0.5.0
Date: Fri, 04 Jul 2025 05:30:31 +0000
Message-ID: <391139.rc2184452607@nixpkgs.nixlore.dev>
In-Reply-To: <391139.rc2184145769@nixpkgs.nixlore.dev>
References: <391139@nixpkgs.nixlore.dev> <391139.rc2184145769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391139#discussion_r2184452607
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminal-toys/package.nix b/pkgs/by-name/te/terminal-toys/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  cargoHash = "sha256-qz0Crz0B3Gn23+g30kTytPlmAe1F+8WsBu61TSHDoQo=";
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
> +
> +  meta = {
> +    description = "screensavers for your terminal";
> +    homepage = "https://github.com/Seebass22/terminal-toys";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ yiyu ];

Thanks for the review.  I currently have another PR opened, and I'm not sure if I should wait until it's merged and rebased this onto master, so I wouldn't have to duplicate commits for maintainer's list.  What do you think?
