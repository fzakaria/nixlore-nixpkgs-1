From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.llm-clip: init at 0.1
Date: Mon, 29 Dec 2025 00:07:01 +0000
Message-ID: <268955.rc2650007514@nixpkgs.nixlore.dev>
In-Reply-To: <268955.patch.e97c45384e77@nixpkgs.nixlore.dev>
References: <268955@nixpkgs.nixlore.dev> <268955.patch.e97c45384e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268955#discussion_r2650007514
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-clip/default.nix b/pkgs/development/python-modules/llm-clip/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "0.1";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "simonw";
> +    repo = pname;

```suggestion
    repo = llm-clip;
```
