From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rescript-language-server: init at 1.62.0
Date: Sun, 02 Mar 2025 20:11:46 +0000
Message-ID: <379703.rc1976706153@nixpkgs.nixlore.dev>
In-Reply-To: <379703.patch.246146fb401a@nixpkgs.nixlore.dev>
References: <379703@nixpkgs.nixlore.dev> <379703.patch.246146fb401a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379703#discussion_r1976706153
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rescript-language-server/package.nix b/pkgs/by-name/re/rescript-language-server/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  pname = "rescript-language-server";
> +
> +  src = fetchFromGitHub {
> +    tag = version;
> +    owner = "rescript-lang";
> +    repo = "rescript-vscode";
> +    hash = "sha256-Tox5Qq0Kpqikac90sQww2cGr9RHlXnVy7GMnRA18CoA=";

```suggestion
    owner = "rescript-lang";
    repo = "rescript-vscode";
    tag = version;
    hash = "sha256-Tox5Qq0Kpqikac90sQww2cGr9RHlXnVy7GMnRA18CoA=";
```
