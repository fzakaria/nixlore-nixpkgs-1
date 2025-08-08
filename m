From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deppa: init at 1.2
Date: Fri, 08 Aug 2025 05:32:55 +0000
Message-ID: <417396.rc2261972942@nixpkgs.nixlore.dev>
In-Reply-To: <417396.patch.3a143b4927c0@nixpkgs.nixlore.dev>
References: <417396@nixpkgs.nixlore.dev> <417396.patch.3a143b4927c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417396#discussion_r2261972942
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deppa/package.nix b/pkgs/by-name/de/deppa/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchFromGitea,
> +  installShellFiles,
> +  lib,
> +  ...
> +}:
> +buildGoModule {
> +  pname = "deppa";
> +  version = "1.2";

Where did you get this version from?  I only see `1.0` and `1.1` tagged.
