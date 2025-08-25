From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.minimal-tmux-status: init at 0-unstable-2025-06-04
Date: Mon, 25 Aug 2025 09:58:45 +0000
Message-ID: <420215.rc2297670630@nixpkgs.nixlore.dev>
In-Reply-To: <420215.rc2169454212@nixpkgs.nixlore.dev>
References: <420215@nixpkgs.nixlore.dev> <420215.rc2169454212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420215#discussion_r2297670630
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -408,6 +408,31 @@ in
> [...]
> +    version = "1.0";
> +    src = fetchFromGitHub {
> +      owner = "niksingh710";
> +      repo = "minimal-tmux-status";
> +      rev = "de2bb049a743e0f05c08531a0461f7f81da0fc72";
> +      hash = "sha256-0gXtFVan+Urb79AjFOjHdjl3Q73m8M3wFSo3ZhjxcBA=";
> +    };
> +    meta = with lib; {

Does it increase eval time, actually?
