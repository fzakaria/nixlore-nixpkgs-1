From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Wed, 16 Jul 2025 11:38:15 +0000
Message-ID: <419149.rc2210121419@nixpkgs.nixlore.dev>
In-Reply-To: <419149.rc2186055065@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev> <419149.rc2186055065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#discussion_r2210121419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -49,6 +49,9 @@
>  - `reaction` has been updated to version 2, which includes some breaking changes.
>    For more information, [check the release article](https://blog.ppom.me/en-reaction-v2).
>  
> +- `searx` was updated to use `envsubst` instead of `sed` for parsing config environment variables.

That definitely needs to be explained like this. I didn't even grasp it when first time reading it.
