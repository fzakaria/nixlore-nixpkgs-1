From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugit: init at 5.8
Date: Sat, 03 Aug 2024 00:16:33 +0000
Message-ID: <330925.rc1702415507@nixpkgs.nixlore.dev>
In-Reply-To: <330925.patch.9f1bc42ec8c3@nixpkgs.nixlore.dev>
References: <330925@nixpkgs.nixlore.dev> <330925.patch.9f1bc42ec8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330925#discussion_r1702415507
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ug/ugit/package.nix b/pkgs/by-name/ug/ugit/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "ugit";
> +  version = "5.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "Bhupesh-V";
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```
