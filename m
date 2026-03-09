From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Mon, 09 Mar 2026 19:39:22 +0000
Message-ID: <332296.rc2907545379@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.54885418ae59@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.54885418ae59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r2907545379
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  libnetfilter_queue,
> +  libnfnetlink,
> +  nodejs,
> +  buildNpmPackage,
> +}:
> +let
> +  pname = "ot-br-posix";
> +  version = "0-unstable-2025-05-30";

`2025-06-12` is out now !
