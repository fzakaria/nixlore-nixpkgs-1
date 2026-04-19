From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netket: init at 3.21.0
Date: Sun, 19 Apr 2026 19:47:50 +0000
Message-ID: <296740.rc3107405316@nixpkgs.nixlore.dev>
In-Reply-To: <296740.patch.d7303d322df9@nixpkgs.nixlore.dev>
References: <296740@nixpkgs.nixlore.dev> <296740.patch.d7303d322df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296740#discussion_r3107405316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netket/default.nix b/pkgs/development/python-modules/netket/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  pname = "netket";
> +  version = "3.21.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "netket";
> +    repo = "netket";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
