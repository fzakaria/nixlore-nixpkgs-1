From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbping: init at 0.6.1
Date: Fri, 01 Aug 2025 01:10:46 +0000
Message-ID: <369929.rc2246665860@nixpkgs.nixlore.dev>
In-Reply-To: <369929@nixpkgs.nixlore.dev>
References: <369929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369929#discussion_r2246665860
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/nping-rs/package.nix b/pkgs/by-name/np/nping-rs/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "hanshuaikang";
> +    repo = "Nping";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
