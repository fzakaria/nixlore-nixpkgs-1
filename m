From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bicep-lsp: init 0.34.44
Date: Mon, 14 Apr 2025 20:02:01 +0000
Message-ID: <397765.rc2042850348@nixpkgs.nixlore.dev>
In-Reply-To: <397765.patch.4beebdd82052@nixpkgs.nixlore.dev>
References: <397765@nixpkgs.nixlore.dev> <397765.patch.4beebdd82052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397765#discussion_r2042850348
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bicep-lsp/package.nix b/pkgs/by-name/bi/bicep-lsp/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +buildDotnetModule rec {
> +  pname = "bicep-lsp";
> +  version = "0.34.44";
> +
> +  src = fetchFromGitHub {
> +    owner = "Azure";
> +    repo = "bicep";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
Sorry, just noticed.
