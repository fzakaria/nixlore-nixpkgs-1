From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.power-theme: unstable-2020-11-18 -> unstable-2024-05-12
Date: Sat, 13 Jul 2024 00:35:33 +0000
Message-ID: <311179.rc1676581964@nixpkgs.nixlore.dev>
In-Reply-To: <311179.rc1676565947@nixpkgs.nixlore.dev>
References: <311179@nixpkgs.nixlore.dev> <311179.rc1676565947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311179#discussion_r1676581964
X-GitHub-Login: redyf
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

There isn't, just fixed it :+1:
