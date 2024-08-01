From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 20:46:02 +0000
Message-ID: <331355.rc1700822678@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1700780524@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1700780524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1700822678
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -1,26 +1,21 @@
> [...]
> +  fetchFromGitHub,
> +  fontconfig,
> +  libICE,
> +  libSM,
> +  libX11,
> +  nexusmods-app,
> +  runCommand,
> +  pname ? "nexusmods-app",

> I also prefer how the former is intrinsically clear about its purpose.

I prefer how the latter is more clear about the thing I care about. But of course people care about different things. :grin:

I still prefer the original design, but I'll let other reviewers decide.
