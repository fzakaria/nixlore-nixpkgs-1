From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nihstro: init at 0-unstable-2024-05-05
Date: Sat, 16 Nov 2024 10:22:45 +0000
Message-ID: <356377.rc1844951567@nixpkgs.nixlore.dev>
In-Reply-To: <356377.patch.144d85f014e2@nixpkgs.nixlore.dev>
References: <356377@nixpkgs.nixlore.dev> <356377.patch.144d85f014e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356377#discussion_r1844951567
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nihstro/package.nix b/pkgs/by-name/ni/nihstro/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  fetchFromGitHub,
> +  ninja,
> +  unstableGitUpdater,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "nihstro";
> +  version = "0-unstable-2024-05-5";

```suggestion
  version = "0-unstable-2024-05-05";
```
