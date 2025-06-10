From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carpalx: init at 0.12
Date: Tue, 10 Jun 2025 17:19:25 +0000
Message-ID: <397165.rc2138412037@nixpkgs.nixlore.dev>
In-Reply-To: <397165.patch.3a832ca64bd6@nixpkgs.nixlore.dev>
References: <397165@nixpkgs.nixlore.dev> <397165.patch.3a832ca64bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397165#discussion_r2138412037
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/carpalx/package.nix b/pkgs/by-name/ca/carpalx/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  );
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "carpalx";
> +  version = "0.12";
> +
> +  src = fetchzip {
> +    url = "https://mk.bcgsc.ca/carpalx/distribution/${finalAttrs.pname}-${finalAttrs.version}.tgz";

```suggestion
    url = "https://mk.bcgsc.ca/carpalx/distribution/carpalx-${finalAttrs.version}.tgz";
```
