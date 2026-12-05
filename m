From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrive: init at 1.6.0
Date: Sat, 05 Dec 2026 10:28:58 +0000
Message-ID: <521762.rc4810499979@nixpkgs.nixlore.dev>
In-Reply-To: <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r4810499979
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205102858.6tdvWZPG23TH3Yj_FbUJ34e6_1t9hap8r2MqlwGVrPE@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,358 @@
> [...]
> +
> +      __structuredAttrs = true;
> +      strictDeps = true;
> +
> +      src = fetchFromGitHub {
> +        owner = "Revolutionary-Games";
> +        repo = "Thrive";
> +        rev = "v${finalAttrs.version}";

```suggestion
        tag = "v${finalAttrs.version}";
```
