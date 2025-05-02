From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Fri, 02 May 2025 05:44:52 +0000
Message-ID: <379994.rc2071125431@nixpkgs.nixlore.dev>
In-Reply-To: <379994.rc2070256194@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev> <379994.rc2070256194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#discussion_r2071125431
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprpanel/package.nix b/pkgs/by-name/hy/hyprpanel/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  wl-clipboard,
> +  writeShellScript,
> +
> +  enableCuda ? config.cudaSupport,
> +}:
> +ags.bundle {
> +  pname = "hyprpanel";
> +  version = "unstable-2025-02-17";

it is `{version}-unstable-{date}` but as hyprpanel has [no releases yet](https://github.com/Jas-SinghFSU/HyprPanel/discussions/792) it is `0`.
