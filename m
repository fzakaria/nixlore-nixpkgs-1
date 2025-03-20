From: "LinuxWhatA" <LinuxWhatA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dev-sidecar: init at 2.0.0
Date: Thu, 20 Mar 2025 13:29:54 +0000
Message-ID: <373006.rc2005651756@nixpkgs.nixlore.dev>
In-Reply-To: <373006.rc1987560894@nixpkgs.nixlore.dev>
References: <373006@nixpkgs.nixlore.dev> <373006.rc1987560894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373006#discussion_r2005651756
X-GitHub-Login: LinuxWhatA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dev-sidecar/package.nix b/pkgs/by-name/de/dev-sidecar/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +let
> +  pname = "dev-sidecar";
> +  version = "1.8.9";
> +
> +  src = fetchurl {
> +    url = "https://github.com/docmirror/dev-sidecar/releases/download/v${version}/DevSidecar-${version}-node17.AppImage";

OK, I'll close this PR until the upstream is updated.
