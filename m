From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ignition: init at 1.1.3
Date: Thu, 01 May 2025 15:20:23 +0000
Message-ID: <385228.rc2070399637@nixpkgs.nixlore.dev>
In-Reply-To: <385228.rc2070285536@nixpkgs.nixlore.dev>
References: <385228@nixpkgs.nixlore.dev> <385228.rc2070285536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385228#discussion_r2070399637
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/ignition/package.nix b/pkgs/by-name/ig/ignition/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +

I sometimes separate dependencies by whitespace into related chunks.
Though nowadays I don't do this that much anymore.
I now just sort the list.
