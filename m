From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnut: init at 0-unstable-2024-07-24
Date: Thu, 24 Oct 2024 08:06:08 +0000
Message-ID: <329566.rc1814483809@nixpkgs.nixlore.dev>
In-Reply-To: <329566.rc1814472566@nixpkgs.nixlore.dev>
References: <329566@nixpkgs.nixlore.dev> <329566.rc1814472566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329566#discussion_r1814483809
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnut/package.nix b/pkgs/by-name/pn/pnut/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  lib,
> +  gccStdenv,
> +  fetchFromGitHub,
> +}:
> +
> +gccStdenv.mkDerivation {
> +  pname = "pnut";
> +  version = "0-unstable-2024-07-24";

Are you driving a bot? I need to remind you that it may not be appropriate to directly ask for an update on a PR that has been stalled for a long time.
