From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beets: modernize and disable failing test
Date: Fri, 28 Feb 2025 08:53:09 +0000
Message-ID: <385592.rc1975040058@nixpkgs.nixlore.dev>
In-Reply-To: <385592.rc1975027118@nixpkgs.nixlore.dev>
References: <385592@nixpkgs.nixlore.dev> <385592.rc1975027118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385592#discussion_r1975040058
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -144,6 +145,7 @@ python3Packages.buildPythonApplication {
>        mock
>        rarfile
>        responses
> +      writableTmpDirAsHomeHook
>      ]

Oh, then I agree. I was not keen on mixing both.
