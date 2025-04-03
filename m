From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-k2k: init at 0-unstable-2024-11-06
Date: Thu, 03 Apr 2025 15:27:10 +0000
Message-ID: <391534.rc2027259981@nixpkgs.nixlore.dev>
In-Reply-To: <391534.patch.a07fead2ea9d@nixpkgs.nixlore.dev>
References: <391534@nixpkgs.nixlore.dev> <391534.patch.a07fead2ea9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391534#discussion_r2027259981
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/interception-k2k.nix b/pkgs/tools/inputmethods/interception-tools/interception-k2k.nix
> @@ -0,0 +1,26 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "interception-k2k";
> +  version = "0-unstable-2024-11-06";
> +
> +  src = fetchFromGitHub {
> +    owner = "zsugabubus";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "interception-k2k";
```

(Nit) `repo = pname` is an anti-pattern

Otherwise LGTM
