From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlterm: unbreak
Date: Sat, 04 Jan 2025 20:02:01 +0000
Message-ID: <370949.rc1903146743@nixpkgs.nixlore.dev>
In-Reply-To: <370949.rc1903144618@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev> <370949.rc1903144618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949#discussion_r1903146743
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,5 +1,6 @@
> -{
> +args@{

I don't like it *much* but this is preferable better to the diff noise caused by replacing all references to `stdenv` with `stdenv'` IMHO.
