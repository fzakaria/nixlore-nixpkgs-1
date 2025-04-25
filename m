From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemat: init at 0.4.0
Date: Fri, 25 Apr 2025 19:18:20 +0000
Message-ID: <401101.rc2060769439@nixpkgs.nixlore.dev>
In-Reply-To: <401101.patch.e673213ed298@nixpkgs.nixlore.dev>
References: <401101@nixpkgs.nixlore.dev> <401101.patch.e673213ed298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401101#discussion_r2060769439
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schemat/package.nix b/pkgs/by-name/sc/schemat/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "raviqqe";
> +    repo = "schemat";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-LFUXohgQQObuyXv0dVzaok922x0G6zd2vqxDvJU506U=";
> +  };
> +
> +  useFetchCargoVendor = true;

is the default now
```suggestion
```
