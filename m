From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow-editor: init at 0.2.1
Date: Fri, 10 Jan 2025 08:00:04 +0000
Message-ID: <367866.rc1909963500@nixpkgs.nixlore.dev>
In-Reply-To: <367866.rc1909959610@nixpkgs.nixlore.dev>
References: <367866@nixpkgs.nixlore.dev> <367866.rc1909959610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367866#discussion_r1909963500
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-editor/build.zig.zon.nix b/pkgs/by-name/fl/flow-editor/build.zig.zon.nix
> @@ -0,0 +1,195 @@
> [...]
> +  fetchgit,
> +  runCommandLocal,
> +  zig,
> +  name ? "zig-packages",
> +}:
> +
> +with builtins;
> +with lib;

#autoFacepalm
