From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Sat, 05 Jul 2025 10:06:42 +0000
Message-ID: <419149.rc2187049970@nixpkgs.nixlore.dev>
In-Reply-To: <419149.rc2186055065@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev> <419149.rc2186055065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#discussion_r2187049970
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -49,6 +49,9 @@
>  - `reaction` has been updated to version 2, which includes some breaking changes.
>    For more information, [check the release article](https://blog.ppom.me/en-reaction-v2).
>  
> +- `searx` was updated to use `envsubst` instead of `sed` for parsing config environment variables.

This could be explained directly here, though. With a couple of examples.
