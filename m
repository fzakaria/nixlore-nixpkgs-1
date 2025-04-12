From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sat, 12 Apr 2025 17:44:46 +0000
Message-ID: <397316.rc2040707522@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2040689526@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2040689526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2040707522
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

I'd like to keep this near the `runtimeDirectory` variable on the next line. Instead, I've updated `runtimeDirectory` to directly reference this variable.

I'm going to mark this (and the related comment below) resolved. Feel free to reopen if you disagree.
