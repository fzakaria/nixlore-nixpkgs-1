From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pulumi: 3.122.0 -> 3.152.0
Date: Sun, 23 Feb 2025 17:08:26 +0000
Message-ID: <382594.rc1966837256@nixpkgs.nixlore.dev>
In-Reply-To: <382594.rc1966511508@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev> <382594.rc1966511508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594#discussion_r1966837256
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
> @@ -102,11 +111,13 @@ buildGoModule rec {
>    # Allow tests that bind or connect to localhost on macOS.
>    __darwinAllowLocalNetworking = true;
>  
> +  pulumiExe = if canExecute then "${placeholder "out"}/bin/pulumi" else "pulumi";

Done.
