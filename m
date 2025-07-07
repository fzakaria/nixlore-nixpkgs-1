From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lswmi: init at v1.2.0
Date: Mon, 07 Jul 2025 03:52:48 +0000
Message-ID: <423087.rc2188911519@nixpkgs.nixlore.dev>
In-Reply-To: <423087.patch.72f850276118@nixpkgs.nixlore.dev>
References: <423087@nixpkgs.nixlore.dev> <423087.patch.72f850276118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423087#discussion_r2188911519
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lswmi/package.nix b/pkgs/by-name/ls/lswmi/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "lswmi";
> +  version = "1.2.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Wer-Wolf";
> +    repo = "lswmi";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
