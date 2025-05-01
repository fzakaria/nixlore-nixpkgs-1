From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brigand: remove
Date: Thu, 01 May 2025 05:26:07 +0000
Message-ID: <403000.rc2069866243@nixpkgs.nixlore.dev>
In-Reply-To: <403000.rc2068970617@nixpkgs.nixlore.dev>
References: <403000@nixpkgs.nixlore.dev> <403000.rc2068970617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403000#discussion_r2069866243
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -355,6 +355,7 @@ mapAliases {
>    bpb = throw "bpb has been removed as it is unmaintained and not compatible with recent Rust versions"; # Added 2024-04-30
>    bpftool = throw "'bpftool' has been renamed to/replaced by 'bpftools'"; # Converted to throw 2024-10-17
>    brasero-original = lib.warnOnInstantiate "Use 'brasero-unwrapped' instead of 'brasero-original'" brasero-unwrapped; # Added 2024-09-29
> +  bridgand = throw "'brigand' has been removed due to being unmaintained"; # Added 2024-04-30

I feel silly. Changed, should now be finally correct
