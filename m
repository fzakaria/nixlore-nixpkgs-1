From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpnote: init at 1.23.9
Date: Mon, 11 Mar 2024 09:27:55 +0000
Message-ID: <294931.rc1519389992@nixpkgs.nixlore.dev>
In-Reply-To: <294931.patch.9b5f5844404f@nixpkgs.nixlore.dev>
References: <294931@nixpkgs.nixlore.dev> <294931.patch.9b5f5844404f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294931#discussion_r1519389992
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpnote/package.nix b/pkgs/by-name/tp/tpnote/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    repo = "tp-note";
> +    rev = "v${version}";
> +    hash = "sha256-HOCd5N8oS8N+9alR3cG7IEghvhvcc8A+O24L6FD1F38=";
> +  };
> +
> +  cargoHash = "sha256-T1AYiwGPolYUhJQzTyR7v5dqqNFUCSfSBzU3CithZPw=";
> +
> +  patches = [

This can go because there are no patches.
