From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockutil: 3.0.2 -> 3.1.3 and refactor to build from source
Date: Tue, 05 Mar 2024 06:42:46 +0000
Message-ID: <293032.rc1512204913@nixpkgs.nixlore.dev>
In-Reply-To: <293032.rc1511823535@nixpkgs.nixlore.dev>
References: <293032@nixpkgs.nixlore.dev> <293032.rc1511823535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293032#discussion_r1512204913
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/dockutil/default.nix b/pkgs/os-specific/darwin/dockutil/default.nix
> @@ -1,29 +1,45 @@
> [...]
> +, swift
> +, swiftpm
> +, swiftpm2nix
> +, darwin
> +}:
> +
> +let
> +  generated = swiftpm2nix.helpers ./generated;

Can you provide more context and details around your thinking on this, @SuperSandro? Is it something that is already being worked on, where contributions would be helpful and appreciated or is it something that needs to be thought out and began from scratch?
