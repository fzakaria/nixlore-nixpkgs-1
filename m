From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-go: init at 0.2.3
Date: Thu, 10 Jul 2025 07:51:39 +0000
Message-ID: <422870.rc2196896222@nixpkgs.nixlore.dev>
In-Reply-To: <422870.patch.0ba2a4fdae97@nixpkgs.nixlore.dev>
References: <422870@nixpkgs.nixlore.dev> <422870.patch.0ba2a4fdae97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422870#discussion_r2196896222
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaper-go/package.nix b/pkgs/by-name/re/reaper-go/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-NXRqKO76RoxEvR7slMmUDdesRFMxDJpX/IGxoTDwJVU=";
> +  };
> +
> +  vendorHash = "sha256-PxZ+fx5wkYuggMfpTfkc8quSssCzXdIcwjdR4qhDbqE=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

nit: -s implies -w
