From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airgorah: init at 0.7.3
Date: Tue, 10 Sep 2024 08:36:12 +0000
Message-ID: <340720.rc1751519596@nixpkgs.nixlore.dev>
In-Reply-To: <340720.patch.12d52cd3e0be@nixpkgs.nixlore.dev>
References: <340720@nixpkgs.nixlore.dev> <340720.patch.12d52cd3e0be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340720#discussion_r1751519596
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airgorah/package.nix b/pkgs/by-name/ai/airgorah/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    hash = "sha256-cIb40TKkk3gfy4dTP8WyZqQkRGj5nItaQ3NSfexCUOA=";
> +  };
> +
> +  cargoHash = "sha256-sJFOpxBW6Z8ewfyhJuxZByJNgaEmezw15OQt9KjFaec=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    copyDesktopItems

missing `wrapGAppsHook4`? (Don't say it works, you'll notice when people report a problem like file dialog)
