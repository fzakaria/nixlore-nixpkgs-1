From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 09:51:06 +0000
Message-ID: <296581.rc1527459836@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527459298@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527459298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527459836
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix b/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix
> @@ -10,7 +10,7 @@
>  
>  makeSetupHook {
>    name = "make-binary-wrapper-hook";
> -  propagatedBuildInputs = [ dieHook ];
> +  propagatedBuildInputs = [ dieHook cc ];

@artemist can you comment? here's the original commit https://github.com/rhelmot/nixpkgs/commit/4e0769e941b81817c0372cf833d73476ea92e756
