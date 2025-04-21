From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alan_2: unbreak on gcc 14, modernize; alan: modernize
Date: Mon, 21 Apr 2025 22:09:15 +0000
Message-ID: <400242.rc2053050710@nixpkgs.nixlore.dev>
In-Reply-To: <400242.rc2053047329@nixpkgs.nixlore.dev>
References: <400242@nixpkgs.nixlore.dev> <400242.rc2053047329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400242#discussion_r2053050710
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alan/package.nix b/pkgs/by-name/al/alan/package.nix
> @@ -8,14 +8,14 @@
> [...]
>    pname = "alan";
>    version = "3.0beta8";
>  
>    src = fetchFromGitHub {
>      owner = "alan-if";
>      repo = "alan";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

Upstream has added a few changes since this tag from 2021. I'll check whether it's OK to use these and then submit a follow-up PR.
