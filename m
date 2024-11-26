From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typespec: init at 0.64.0
Date: Tue, 26 Nov 2024 09:24:21 +0000
Message-ID: <359016.rc1858115256@nixpkgs.nixlore.dev>
In-Reply-To: <359016.patch.0e80b9af0ff2@nixpkgs.nixlore.dev>
References: <359016@nixpkgs.nixlore.dev> <359016.patch.0e80b9af0ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359016#discussion_r1858115256
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typespec/package.nix b/pkgs/by-name/ty/typespec/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "typespec";
> +  version = "0.62.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "typespec";
> +    rev = "typespec@${finalAttrs.version}";

`refs/tags/typesspec@${finalAttrs.version}` is safer
