From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mev-boost: init at 1.6
Date: Fri, 10 Nov 2023 20:34:23 +0000
Message-ID: <266712.rc1389888103@nixpkgs.nixlore.dev>
In-Reply-To: <266712.r1725585995@nixpkgs.nixlore.dev>
References: <266712@nixpkgs.nixlore.dev> <266712.r1725585995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266712#discussion_r1389888103
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/mev-boost/default.nix b/pkgs/applications/blockchains/mev-boost/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildGoModule rec {
> +  pname = "mev-boost";
> +  version = "1.6";
> +  src = fetchFromGitHub {
> +      owner = "flashbots";
> +      repo = "mev-boost";
> +      rev = "v${version}";
> +      sha256 = "sha256-vzgX9irpI5i85bohppyL5KWQuf71SryRu1gkhWSCVKk=";

```suggestion
      hash = "sha256-vzgX9irpI5i85bohppyL5KWQuf71SryRu1gkhWSCVKk=";
```
