From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oklch-color-picker: init at 2.2.1
Date: Wed, 02 Jul 2025 20:28:06 +0000
Message-ID: <419020.rc2180915890@nixpkgs.nixlore.dev>
In-Reply-To: <419020.rc2180878924@nixpkgs.nixlore.dev>
References: <419020@nixpkgs.nixlore.dev> <419020.rc2180878924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419020#discussion_r2180915890
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/oklch-color-picker/package.nix b/pkgs/by-name/ok/oklch-color-picker/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  runtimeDependencies = [
> +    pkgs.wayland
> +    pkgs.libxkbcommon
> +    pkgs.libGL
> +  ];

Did this fix the darwin build?
