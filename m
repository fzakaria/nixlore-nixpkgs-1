From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbtpl: init at 1.1.0
Date: Mon, 07 Jul 2025 05:33:38 +0000
Message-ID: <422607.rc2189009883@nixpkgs.nixlore.dev>
In-Reply-To: <422607.patch.1febde0e97a5@nixpkgs.nixlore.dev>
References: <422607@nixpkgs.nixlore.dev> <422607.patch.1febde0e97a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422607#discussion_r2189009883
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbtpl/package.nix b/pkgs/by-name/db/dbtpl/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  vendorHash = "sha256-5ISkkGnuhmmFVGiHrgPD4LepFNjHUab28Siuqt6ZKdA=";
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  preBuild = ''

```suggestion
  postPatch = ''
```
A bit more idiomatic to edit source in a patch-adjacent phase
