From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puffin: init at 2.1.1
Date: Tue, 29 Oct 2024 06:43:26 +0000
Message-ID: <333574.rc1820172721@nixpkgs.nixlore.dev>
In-Reply-To: <333574.patch.9bf46703f8ac@nixpkgs.nixlore.dev>
References: <333574@nixpkgs.nixlore.dev> <333574.patch.9bf46703f8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333574#discussion_r1820172721
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/puffin/package.nix b/pkgs/by-name/pu/puffin/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "puffin";
> +  version = "2.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "siddhantac";
> +    repo = pname;

Mere suggestion

```suggestion
    repo = "puffin";
```
