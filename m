From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-system-tools: init at unstable-2023-11-14
Date: Fri, 17 Nov 2023 21:44:39 +0000
Message-ID: <267507.rc1397916641@nixpkgs.nixlore.dev>
In-Reply-To: <267507.rc1393465267@nixpkgs.nixlore.dev>
References: <267507@nixpkgs.nixlore.dev> <267507.rc1393465267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267507#discussion_r1397916641
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-system-tools/package.nix b/pkgs/by-name/fr/framework-system-tools/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "FrameworkComputer";
> +    repo = "framework-system";
> +    inherit rev;
> +    hash = "sha256-qDtW4DvY19enCfkOBRaako9ngAkmSreoNWlL4QE2FAk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cargo

Ah yes thanks. this is a forgotten leftover from trying to also build the efi file, which failed
