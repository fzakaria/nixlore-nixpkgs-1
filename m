From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.thinqconnect: 0.9.7-unstable-2024-09-09 -> 0.9.9
Date: Wed, 30 Oct 2024 03:53:40 +0000
Message-ID: <352197.rc1821824411@nixpkgs.nixlore.dev>
In-Reply-To: <352197.patch.626d52a01a6a@nixpkgs.nixlore.dev>
References: <352197@nixpkgs.nixlore.dev> <352197.patch.626d52a01a6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352197#discussion_r1821824411
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thinqconnect/default.nix b/pkgs/development/python-modules/thinqconnect/default.nix
> @@ -11,16 +11,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "thinq-connect";
>      repo = "pythinqconnect";
> -    # https://github.com/thinq-connect/pythinqconnect/issues/1
> -    rev = "39d535a2a5d1067a110eea37ae92002d0793b7e9";
> +    rev = "refs/tags/${version}";
>      hash = "sha256-+nQAUqg5rB2eJgPBJJR8NsQ1O2Wb4UsbBQVPir1jyAU=";

Please update `src.hash`.
