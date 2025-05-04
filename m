From: "tscolari" <tscolari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: switch instances of lib.teams.*.members to the new meta.teams attribute
Date: Sun, 04 May 2025 15:49:57 +0000
Message-ID: <400458.rc2072649838@nixpkgs.nixlore.dev>
In-Reply-To: <400458.patch.05580f4b4433@nixpkgs.nixlore.dev>
References: <400458@nixpkgs.nixlore.dev> <400458.patch.05580f4b4433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400458#discussion_r2072649838
X-GitHub-Login: tscolari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -364,7 +364,7 @@ let
>              homepage
>              mainProgram
>              license
> -            maintainers

It looks like this change broke neovim on unstable.
