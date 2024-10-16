From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Wed, 16 Oct 2024 13:39:04 +0000
Message-ID: <340136.rc1803125856@nixpkgs.nixlore.dev>
In-Reply-To: <340136.rc1803125049@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev> <340136.rc1803125049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#discussion_r1803125856
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -376,20 +378,31 @@ let
>            (lib.mapAttrsToList (k: v: "${k}:${v}") data.credentialFiles);
>  
>          # Run as root (Prefixed with +)

would move below the new let block (where the actual "+" is)
