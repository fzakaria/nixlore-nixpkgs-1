From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundalike: init at 0.1.2
Date: Sun, 09 Mar 2025 10:52:49 +0000
Message-ID: <388332.rc1986290017@nixpkgs.nixlore.dev>
In-Reply-To: <388332.patch.bd9ebda4bf20@nixpkgs.nixlore.dev>
References: <388332@nixpkgs.nixlore.dev> <388332.patch.bd9ebda4bf20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388332#discussion_r1986290017
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundalike/package.nix b/pkgs/by-name/so/soundalike/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "soundalike";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "derat";
> +    repo = "soundalike";
> +    rev = "v0.1.2";

```suggestion
    tag = "v${version}";
```
