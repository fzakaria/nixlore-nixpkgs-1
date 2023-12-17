From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbus-xmlgen: init at 3.1.1
Date: Sun, 17 Dec 2023 10:10:10 +0000
Message-ID: <274821.rc1429112983@nixpkgs.nixlore.dev>
In-Reply-To: <274821.patch.6582c473f190@nixpkgs.nixlore.dev>
References: <274821@nixpkgs.nixlore.dev> <274821.patch.6582c473f190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274821#discussion_r1429112983
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zb/zbus-xmlgen/package.nix b/pkgs/by-name/zb/zbus-xmlgen/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "3.1.1";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    hash = "sha256-vaefyfasOLFFYWPjSJFgjIFkvnRiJVe/GLYUQxUYlt0=";
> +  };
> +
> +  cargoSha256 = "WXJ49X4B2aNy1zPbTllIzRhZJvF+RwfQ0Hhm/D+LQfk=";

Use `cargoHash` instead as described in https://github.com/NixOS/nixpkgs/blob/965120bec609e6d5508a378028e04f35f3edcdc9/doc/languages-frameworks/rust.section.md?plain=1#L50
