From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtrash: init at 0.0.5
Date: Mon, 22 Jan 2024 03:19:42 +0000
Message-ID: <281705.rc1461313597@nixpkgs.nixlore.dev>
In-Reply-To: <281705.patch.a20f6f4acb69@nixpkgs.nixlore.dev>
References: <281705@nixpkgs.nixlore.dev> <281705.patch.a20f6f4acb69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281705#discussion_r1461313597
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtrash/package.nix b/pkgs/by-name/gt/gtrash/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "gtrash";
> +  version = "0.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "umlx5h";
> +    repo = pname;

nit: the package name and the repo name is not necessarily connected.

```suggestion
    repo = "gtrash";
```
