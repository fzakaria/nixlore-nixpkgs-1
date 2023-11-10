From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.line-profiler: 4.0.2 -> 4.1.2; rename from line_profiler
Date: Fri, 10 Nov 2023 10:55:52 +0000
Message-ID: <265256.rc1389248431@nixpkgs.nixlore.dev>
In-Reply-To: <265256.patch.1115e9fcf30b@nixpkgs.nixlore.dev>
References: <265256@nixpkgs.nixlore.dev> <265256.patch.1115e9fcf30b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265256#discussion_r1389248431
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ubelt/default.nix b/pkgs/development/python-modules/ubelt/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "Erotemic";
> +    repo = "ubelt";
> +    rev = "refs/tagsv${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
