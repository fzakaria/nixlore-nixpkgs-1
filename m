From: "AkihiroSuda" <AkihiroSuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: 1.0.7 -> 1.1.1
Date: Wed, 21 May 2025 16:25:35 +0000
Message-ID: <409399.rc2100715385@nixpkgs.nixlore.dev>
In-Reply-To: <409399.patch.42bac3d6b263@nixpkgs.nixlore.dev>
References: <409399@nixpkgs.nixlore.dev> <409399.patch.42bac3d6b263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409399#discussion_r2100715385
X-GitHub-Login: AkihiroSuda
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

In v1.1, `lima-additional-guestagents` (`make additional-guestagents`) should be packaged separately from `lima` (`make native`).



- https://github.com/lima-vm/lima/issues/3563

Homebrew:
- https://github.com/Homebrew/homebrew-core/pull/224206
