From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kangaru: init at 4.3.2
Date: Sat, 02 Nov 2024 15:59:33 +0000
Message-ID: <349770.rc1826593130@nixpkgs.nixlore.dev>
In-Reply-To: <349770.rc1826586145@nixpkgs.nixlore.dev>
References: <349770@nixpkgs.nixlore.dev> <349770.rc1826586145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349770#discussion_r1826593130
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kangaru/package.nix b/pkgs/by-name/ka/kangaru/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "kangaru";
> +  version = "4.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "gracicot";
> +    repo = "kangaru";
> +    rev = "v${finalAttrs.version}";

is this purely opinion based or it there any guideline on how to use `rev` i feel like i seen recent commits making the opposite change - but tbh i don't really care either way happy to change if that means it gets merged :sweat_smile:
