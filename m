From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extension-manager: init at 0.6.1
Date: Sat, 15 Mar 2025 13:41:30 +0000
Message-ID: <390131.rc1996865192@nixpkgs.nixlore.dev>
In-Reply-To: <390131.patch.84ef55739ce0@nixpkgs.nixlore.dev>
References: <390131@nixpkgs.nixlore.dev> <390131.patch.84ef55739ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390131#discussion_r1996865192
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extension-manager/package.nix b/pkgs/by-name/ex/extension-manager/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "extension-manager";
> +  version = "0.6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "mjakeman";
> +    repo = "extension-manager";
> +    rev = "v${finalAttrs.version}";

Done.
