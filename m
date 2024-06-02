From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irust: init at 1.71.23
Date: Sun, 02 Jun 2024 18:01:32 +0000
Message-ID: <316607.rc1623627282@nixpkgs.nixlore.dev>
In-Reply-To: <316607.rc1623349289@nixpkgs.nixlore.dev>
References: <316607@nixpkgs.nixlore.dev> <316607.rc1623349289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316607#discussion_r1623627282
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irust/package.nix b/pkgs/by-name/ir/irust/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sigmaSd";
> +    repo = "IRust";
> +    rev = "irust@${version}";
> +    hash = "sha256-+kl22m2Is8CdLlqGSFOglw4/fM1exayaMH05YSuTsbw=";
> +  };
> +
> +  cargoLock = {

Oh sorry, I was under the impression this was necessary for `nix-update` to work. Thanks! :smile: :+1:
