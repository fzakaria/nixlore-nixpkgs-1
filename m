From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.edge-tts: init at 7.0.0
Date: Sun, 02 Mar 2025 14:17:54 +0000
Message-ID: <363824.rc1976639215@nixpkgs.nixlore.dev>
In-Reply-To: <363824.patch.9a4b8ac4d79e@nixpkgs.nixlore.dev>
References: <363824@nixpkgs.nixlore.dev> <363824.patch.9a4b8ac4d79e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363824#discussion_r1976639215
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/edge-tts/default.nix b/pkgs/development/python-modules/edge-tts/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "edge_playback"
> +  ];
> +
> +  meta = {
> +    mainProgram = "edge-tts";
> +    maintainers = with lib.maintainers; [ xddxdd ];
> +    description = "Use Microsoft Edge's online text-to-speech service from Python WITHOUT needing Microsoft Edge or Windows or an API key";
> +    homepage = "https://pypi.org/project/edge-tts/";

```suggestion
    homepage = "https://github.com/rany2/edge-tts";
```
