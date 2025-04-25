From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scenedetect: init at 0.6.6
Date: Fri, 25 Apr 2025 09:05:45 +0000
Message-ID: <401450.rc2059857411@nixpkgs.nixlore.dev>
In-Reply-To: <401450.rc2059362741@nixpkgs.nixlore.dev>
References: <401450@nixpkgs.nixlore.dev> <401450.rc2059362741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401450#discussion_r2059857411
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scenedetect/default.nix b/pkgs/development/python-modules/scenedetect/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Python and OpenCV-based scene cut/transition detection program & library";
> +    homepage = "https://www.scenedetect.com";
> +    changelog = "https://github.com/Breakthrough/PySceneDetect/releases/tag/v${version}-release";
> +    mainProgram = "scenedetect";
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

Afaik building from source is already the default in nixpkgs, so I assume this only needs to be specified if you deviate from that. Also, looking at other packages, specifiying `sourceProvenance = [ fromSource ]` explicitly doesn't seem to be too common. Anyway, I definitely wouldn't consider this a blocker, so feel free to just mark this as resolved.
