From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Sun, 09 Jun 2024 21:57:58 +0000
Message-ID: <315409.rc1632399938@nixpkgs.nixlore.dev>
In-Reply-To: <315409.rc1632326660@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev> <315409.rc1632326660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#discussion_r1632399938
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossia-score/package.nix b/pkgs/by-name/os/ossia-score/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ossia-score";
> +  version = "3.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ossia";
> +    repo = "score";
> +    rev = "fd8efedb29be05ce3b7ea067fdfdcae6537ebb47";

any way to cherry-pick a specific commit instead of a patch file ? it's these two patches in the libossia submodule which are necessary :
https://github.com/ossia/libossia/commit/23f64e41473905d4b5c8c0267140dc60412253ee
https://github.com/ossia/libossia/commit/130e64f916c6805b7bb6bae5617f59051e968e6c
