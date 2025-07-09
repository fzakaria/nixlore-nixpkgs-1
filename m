From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuitime: init at 1.0.1
Date: Wed, 09 Jul 2025 01:42:18 +0000
Message-ID: <423674.rc2193736700@nixpkgs.nixlore.dev>
In-Reply-To: <423674.patch.60a7b7a7d446@nixpkgs.nixlore.dev>
References: <423674@nixpkgs.nixlore.dev> <423674.patch.60a7b7a7d446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423674#discussion_r2193736700
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuitime/package.nix b/pkgs/by-name/tu/tuitime/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nthnd";
> +    repo = "tuime";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-9CGktRXx7IZ0yv/U78SWSifJ6YBIiV8cf5Dq60PPCcQ=";
> +  };
> +
> +  fetchCargoVendor = true;

not necessary unless you plan to backport to 24.11
```suggestion
```
