From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beets: modernize and disable failing test
Date: Thu, 27 Feb 2025 17:13:10 +0000
Message-ID: <385592.rc1974016406@nixpkgs.nixlore.dev>
In-Reply-To: <385592.patch.75bddc6a8fb8@nixpkgs.nixlore.dev>
References: <385592@nixpkgs.nixlore.dev> <385592.patch.75bddc6a8fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385592#discussion_r1974016406
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -137,14 +138,16 @@ python3Packages.buildPythonApplication {
> [...]
>        pytestCheckHook
>        pytest-cov
>        mock
>        rarfile
>        responses
> -    ]
> +    ])
>      ++ pluginWrapperBins;

Nit: The `writeableTmpDirAsHomeHook` addition (nice to know it exists!) can be added here, and the diff might get slightly smaller and nicer :).
