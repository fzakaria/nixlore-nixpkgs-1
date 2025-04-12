From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sat, 12 Apr 2025 17:41:38 +0000
Message-ID: <397316.rc2040707051@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2040690125@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2040690125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2040707051
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -7,6 +7,19 @@
>  let
> 
>    cfg = config.services.postsrsd;
> +  runtimeDirectoryName = "postsrsd";
> +  runtimeDirectory = "/run/postsrsd";
> +  # <<< TODO: follow RFC 42, need a libconfuse format first >>>

I will make this change depending on the outcome of this discussion: https://github.com/NixOS/nixpkgs/pull/397316/files#r2034962932.

For now, I am going to mark this resolved.
