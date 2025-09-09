From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capa: init 9.2.1
Date: Tue, 09 Sep 2025 10:30:52 +0000
Message-ID: <411848.rc2332980363@nixpkgs.nixlore.dev>
In-Reply-To: <411848.patch.23af6ff78b96@nixpkgs.nixlore.dev>
References: <411848@nixpkgs.nixlore.dev> <411848.patch.23af6ff78b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411848#discussion_r2332980363
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capa/package.nix b/pkgs/by-name/ca/capa/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  srcs = {
> +    x86_64-linux = fetchurl {
> +      url = "https://github.com/mandiant/capa/releases/download/v${version}/capa-v${version}-linux.zip";
> +      hash = "sha256-pnWf1KXSSj7oCK0JL7v21/6D+9Mt8C/EPnH5mO7PKTg=";
> +    };
> +    x86_64-darwin = fetchurl {
> +      url = "https://github.com/mandiant/capa/releases/download/v${version}/capa-v${version}-macos.zip";
> +      hash = "${darwinHash}";

```suggestion
      hash = darwinHash;
```
