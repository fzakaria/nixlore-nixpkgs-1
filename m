From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goplantuml: init at 1.6.2
Date: Mon, 09 Jun 2025 23:16:13 +0000
Message-ID: <415408.rc2136650270@nixpkgs.nixlore.dev>
In-Reply-To: <415408.patch.016add8eff37@nixpkgs.nixlore.dev>
References: <415408@nixpkgs.nixlore.dev> <415408.patch.016add8eff37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415408#discussion_r2136650270
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goplantuml/package.nix b/pkgs/by-name/go/goplantuml/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildGoModule rec {
> +  pname = "goplantuml";
> +  version = "1.6.2";
> +  src = fetchFromGitHub {
> +    owner = "jfeliu007";
> +    repo = "goplantuml";
> +    rev = "v${version}";
> +    sha256 = "OnCAqws27e7WsXKmw0clH9Qek+6LNeu2UGD9sKaV4+I=";

```suggestion
    tag = "v${version}";
    hash = "sha256-OnCAqws27e7WsXKmw0clH9Qek+6LNeu2UGD9sKaV4+I=";
```
