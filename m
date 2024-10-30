From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctune: init at 1.3.2
Date: Wed, 30 Oct 2024 08:55:20 +0000
Message-ID: <346944.rc1822150582@nixpkgs.nixlore.dev>
In-Reply-To: <346944.patch.dbd67057425c@nixpkgs.nixlore.dev>
References: <346944@nixpkgs.nixlore.dev> <346944.patch.dbd67057425c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346944#discussion_r1822150582
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctune/package.nix b/pkgs/by-name/ct/ctune/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "An7ar35";
> +    repo = "ctune";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-fy7Wb4R6HDa+cLxI5YWq67gxw1XS/iDDN4M3Rn7GYeI=";
> +  };
> +
> +  nativeBuildInputs = [

Since you already went to the effort of separating deps here, might as well set `strictDeps = true;`
