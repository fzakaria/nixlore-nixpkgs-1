From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] defold: init at 1.9.8
Date: Mon, 17 Mar 2025 23:08:41 +0000
Message-ID: <390803.rc1999821792@nixpkgs.nixlore.dev>
In-Reply-To: <390803.patch.785ee2d81731@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev> <390803.patch.785ee2d81731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803#discussion_r1999821792
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  xorg,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "defold";
> +  version = "1.9.8";
> +
> +  src =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then

Why this condition if you set `platforms = [ "x86_64-linux" ];`?
