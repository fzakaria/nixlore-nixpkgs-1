From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meowpdf: init at 1.0.0
Date: Sun, 04 May 2025 13:15:50 +0000
Message-ID: <404117.rc2072615865@nixpkgs.nixlore.dev>
In-Reply-To: <404117.patch.4c3ce3fc9e8c@nixpkgs.nixlore.dev>
References: <404117@nixpkgs.nixlore.dev> <404117.patch.4c3ce3fc9e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404117#discussion_r2072615865
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meowpdf/package.nix b/pkgs/by-name/me/meowpdf/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "meowpdf";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "monoamine11231";
> +    repo = "meowpdf";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
