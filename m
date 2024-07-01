From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envision: init at 0-unstable-2024-06-23
Date: Mon, 01 Jul 2024 20:51:48 +0000
Message-ID: <321015.rc1661529087@nixpkgs.nixlore.dev>
In-Reply-To: <321015.patch.b9d225182c39@nixpkgs.nixlore.dev>
References: <321015@nixpkgs.nixlore.dev> <321015.patch.b9d225182c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321015#discussion_r1661529087
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
> @@ -0,0 +1,81 @@
> +{ buildFHSEnv
> +, envision-unwrapped
> +}:

nixfmt-rfc-style ^
