From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcpo: init at 0.0.18
Date: Sun, 25 May 2025 16:16:00 +0000
Message-ID: <410836.rc2106244651@nixpkgs.nixlore.dev>
In-Reply-To: <410836.patch.967d41114955@nixpkgs.nixlore.dev>
References: <410836@nixpkgs.nixlore.dev> <410836.patch.967d41114955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410836#discussion_r2106244651
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcpo/default.nix b/pkgs/development/python-modules/mcpo/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  version = "0.0.14";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "open-webui";
> +    repo = pname;

```suggestion
    repo = "mcpo";
```
- see: #277994
