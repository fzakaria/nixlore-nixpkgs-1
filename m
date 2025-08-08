From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaxodraw: init at 2.1-0-unstable-2025-01-18
Date: Fri, 08 Aug 2025 05:34:56 +0000
Message-ID: <417328.rc2261975485@nixpkgs.nixlore.dev>
In-Reply-To: <417328.patch.39f6978c780e@nixpkgs.nixlore.dev>
References: <417328@nixpkgs.nixlore.dev> <417328.patch.39f6978c780e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417328#discussion_r2261975485
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaxodraw/package.nix b/pkgs/by-name/ja/jaxodraw/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  copyDesktopItems,
> +  jdk,
> +  jre,
> +}:
> +
> +let
> +  version = "2.1-0-unstable-2025-01-18";
> +  description = "Java program for drawing Feynman diagrams";

No need to use `let ... in` here.  Why not just use `rec`?
