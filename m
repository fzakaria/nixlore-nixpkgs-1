From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2023.08.06-00.28.06 -> 2024.04.22-11.50.26
Date: Fri, 21 Jun 2024 09:18:29 +0000
Message-ID: <310027.rc1648671721@nixpkgs.nixlore.dev>
In-Reply-To: <310027.patch.190c3792b9bd@nixpkgs.nixlore.dev>
References: <310027@nixpkgs.nixlore.dev> <310027.patch.190c3792b9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310027#discussion_r1648671721
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -12,23 +12,24 @@
> [...]
> +  version = "2024.04.22-11.50.26";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-wc7M2cPRtdaRzZn3GNu/aCbQ2VqxiDxvu/b7qnBVUBo=";
> +    sha256 = "sha256-GyPIFYR+/BZ+vq6+yuer5HoVILXLWNw1sW8XpJ7q4SA=";

```suggestion
    hash = "sha256-GyPIFYR+/BZ+vq6+yuer5HoVILXLWNw1sW8XpJ7q4SA=";
```
