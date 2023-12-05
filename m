From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lpd8editor: init at v0.0.16
Date: Tue, 05 Dec 2023 02:51:06 +0000
Message-ID: <264389.rc1414787183@nixpkgs.nixlore.dev>
In-Reply-To: <264389.patch.668812e47087@nixpkgs.nixlore.dev>
References: <264389@nixpkgs.nixlore.dev> <264389.patch.668812e47087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264389#discussion_r1414787183
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lpd8editor/default.nix b/pkgs/applications/audio/lpd8editor/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-lRp2RhNiIf1VrryfKqYFSbKG3pktw3M7B49fXVoj+C8=";
> +  };
> +
> +  buildInputs = [ qttools ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    alsa-lib

`alsa-lib` should be in `buildInputs` (you can also enable `strictDeps = true` to check for this)
