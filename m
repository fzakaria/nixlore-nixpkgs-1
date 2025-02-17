From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drum-machine: init at 1.0.0
Date: Mon, 17 Feb 2025 21:39:57 +0000
Message-ID: <382492.rc1958794822@nixpkgs.nixlore.dev>
In-Reply-To: <382492.rc1958782520@nixpkgs.nixlore.dev>
References: <382492@nixpkgs.nixlore.dev> <382492.rc1958782520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382492#discussion_r1958794822
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drum-machine/package.nix b/pkgs/by-name/dr/drum-machine/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Modern and intuitive application for creating, playing, and managing drum patterns";
> +    homepage = "https://apps.gnome.org/DrumMachine";
> +    changelog = "https://github.com/Revisto/drum-machine/releases/tag/${src.tag}";

That is true, haven't thought of that 😅
