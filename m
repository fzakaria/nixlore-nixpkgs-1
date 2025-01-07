From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: implement overriding
Date: Tue, 07 Jan 2025 10:25:27 +0000
Message-ID: <358977.rc1905237378@nixpkgs.nixlore.dev>
In-Reply-To: <358977.patch.52016869e0ce@nixpkgs.nixlore.dev>
References: <358977@nixpkgs.nixlore.dev> <358977.patch.52016869e0ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358977#discussion_r1905237378
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -1 +1,28 @@
> [...]
> +        "unshareCgroup"
> +        "unshareUts"
> +        "unshareNet"
> +        "unsharePid"
> +        "unshareIpc"
> +        "privateTmp"
> +      ]
> +    );

Generally, I think I'd also like to get rid of this indirection somehow but that doesn't need to happen in this PR.
