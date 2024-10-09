From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.6
Date: Wed, 09 Oct 2024 19:03:59 +0000
Message-ID: <347284.rc1794068256@nixpkgs.nixlore.dev>
In-Reply-To: <347284.patch.3ff18d4c4bb9@nixpkgs.nixlore.dev>
References: <347284@nixpkgs.nixlore.dev> <347284.patch.3ff18d4c4bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347284#discussion_r1794068256
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  pname = "vtsls";
> +  version = "0.2.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "yioneko";
> +    repo = "vtsls";
> +    rev = "server-v${version}";
> +    sha256 = "sha256-HCi9WLh4IEfhgkQNUVk6IGkQfYagg805Rix78zG6xt0=";

```suggestion
    hash = "sha256-HCi9WLh4IEfhgkQNUVk6IGkQfYagg805Rix78zG6xt0=";
```
