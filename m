From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotlsaflare: init at 2.7.2
Date: Mon, 07 Jul 2025 18:51:28 +0000
Message-ID: <389882.rc2190817722@nixpkgs.nixlore.dev>
In-Reply-To: <389882.patch.6546f7fc5ca6@nixpkgs.nixlore.dev>
References: <389882@nixpkgs.nixlore.dev> <389882.patch.6546f7fc5ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389882#discussion_r2190817722
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotlsaflare/package.nix b/pkgs/by-name/go/gotlsaflare/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "gotlsaflare";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-MryKBTFTdjoi8Bn39kCcyCVsj/C/lPJUaEgliLkHXuQ=";
> +  };
> +
> +  vendorHash = "sha256-ZC1OD7TYE0CL8Vsopgeh+K13Rcm0mI9I2BpdDNpDSWE=";
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
