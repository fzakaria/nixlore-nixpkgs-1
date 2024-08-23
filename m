From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-discord: init at 1.6.1
Date: Fri, 23 Aug 2024 20:32:02 +0000
Message-ID: <336301.rc1729485849@nixpkgs.nixlore.dev>
In-Reply-To: <336301.patch.75498d7bde66@nixpkgs.nixlore.dev>
References: <336301@nixpkgs.nixlore.dev> <336301.patch.75498d7bde66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336301#discussion_r1729485849
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-discord.nix b/pkgs/applications/video/mpv/scripts/mpv-discord.nix
> @@ -0,0 +1,45 @@
> [...]
> +let
> +  version = "1.6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "tnychn";
> +    repo = "mpv-discord";
> +    rev = "v${version}";
> +    hash = "sha256-Uvm4McZR88s9tsstqLz7O2F3KkqsGlGrDoL8RjgQnVI=";

```suggestion
    hash = "sha256-P1UaXGboOiqrXapfLzJI6IT3esNtflkQkcNXt4Umukc=";
```

Remember to check CI failures.
