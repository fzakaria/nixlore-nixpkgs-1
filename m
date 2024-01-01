From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.openllm: fix `optional-dependencies` attribute
Date: Mon, 01 Jan 2024 17:11:08 +0000
Message-ID: <277751.rc1439060495@nixpkgs.nixlore.dev>
In-Reply-To: <277751.rc1438977700@nixpkgs.nixlore.dev>
References: <277751@nixpkgs.nixlore.dev> <277751.rc1438977700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277751#discussion_r1439060495
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openllm/default.nix b/pkgs/development/python-modules/openllm/default.nix
> @@ -91,7 +91,7 @@ buildPythonPackage rec {
>        # diffusers
>        soundfile
>        transformers
> -    ] ++ transformers.optional-dependencies.agents;
> +    ];

Sounds good. I'll give it a go. Converting to draft for now. If it works we might need to revert the other two PRs:
- https://github.com/NixOS/nixpkgs/pull/277788
- https://github.com/NixOS/nixpkgs/pull/277777
