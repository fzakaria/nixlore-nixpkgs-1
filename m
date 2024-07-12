From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.power-theme: unstable-2020-11-18 -> unstable-2024-05-12
Date: Fri, 12 Jul 2024 23:56:43 +0000
Message-ID: <311179.rc1676565947@nixpkgs.nixlore.dev>
In-Reply-To: <311179.patch.6d5dbe79a452@nixpkgs.nixlore.dev>
References: <311179@nixpkgs.nixlore.dev> <311179.patch.6d5dbe79a452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311179#discussion_r1676565947
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -496,12 +496,19 @@ in rec {
> [...]
> +      rev = "16bbde801378a70512059541d104c5ae35be32b9";
> +      hash = "sha256-IyYQyIONMnVBwhhcI3anOPxKpv2TfI2KZgJ5o5JtZ8I=";
> +    };
> +    meta = with lib; {
> +      description = "Tmux powerline theme";
> +      homepage = "https://github.com/wfxr/tmux-power";
> +      license = licenses.mit;
> +      mainProgram = "tmux-power";

There's an executable?
