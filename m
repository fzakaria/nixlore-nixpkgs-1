From: "aldenparker" <aldenparker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.vec: init at 1.1.6
Date: Sat, 21 Jun 2025 21:56:39 +0000
Message-ID: <416328.rc2160165750@nixpkgs.nixlore.dev>
In-Reply-To: <416328@nixpkgs.nixlore.dev>
References: <416328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416328#discussion_r2160165750
X-GitHub-Login: aldenparker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/vec.nix b/pkgs/shells/nushell/plugins/vec.nix
> @@ -0,0 +1,294 @@
> [...]
> +  pkg-config,
> +  nix-update-script,
> +  fetchFromGitHub,
> +  writeText,
> +}:
> +
> +let
> +  lock-diff = writeText "lock.diff" ''

I didn't know if it is acceptable since all of the nu shell plugins are in the same folder. Can I just put it to the side or is there a specific place to put it?
