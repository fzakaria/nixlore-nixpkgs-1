From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 07 Jun 2025 06:01:24 +0000
Message-ID: <404045.rc2133438145@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.6eebb20365bf@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.6eebb20365bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2133438145
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/yomichan-forvo-server/default.nix b/pkgs/games/anki/addons/yomichan-forvo-server/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "364fc6d5d10969f516e0fa283460dfaf08c98e15";
> +    hash = "sha256-Jpee9hkXCiBmSW7hzJ1rAg45XVIiLC8WENc09+ySFVI=";
> +  };
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];
> +  };
> +  meta = {
> +    description = "An audio server for yomichan that scrapes forvo for audio files";

```suggestion
    description = "Audio server for yomichan that scrapes forvo for audio files";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
