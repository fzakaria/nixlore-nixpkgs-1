From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Mon, 09 Dec 2024 12:26:51 +0000
Message-ID: <360310.rc1875897361@nixpkgs.nixlore.dev>
In-Reply-To: <360310.rc1868420685@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev> <360310.rc1868420685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1875897361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pname = "angr-management";
> +  version = "9.2.130";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "angr";
> +    repo = "angr-management";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
we can now do this
