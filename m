From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: 1.0.7 -> 1.1.1
Date: Sun, 08 Jun 2025 19:26:40 +0000
Message-ID: <409399.rc2134805274@nixpkgs.nixlore.dev>
In-Reply-To: <409399.rc2100715385@nixpkgs.nixlore.dev>
References: <409399@nixpkgs.nixlore.dev> <409399.rc2100715385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409399#discussion_r2134805274
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -14,16 +14,16 @@
>  
>  buildGoModule rec {
>    pname = "lima";
> -  version = "1.0.7";
> +  version = "1.1.0";

I'm addressing this updates and splitting in https://github.com/NixOS/nixpkgs/pull/415093

Initially, I considered that adding `withAdditionalGuestAgent` inputs or the `limaMinimal` package would be better for backward compatibility. However, I've concluded that simply splitting it, similar to the upstream approach, is good. Please let me know if my understanding is incorrect.
