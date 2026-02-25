From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add supermicro fan control
Date: Wed, 25 Feb 2026 00:13:59 +0000
Message-ID: <390801.rc2850156121@nixpkgs.nixlore.dev>
In-Reply-To: <390801.patch.79e23a7c3722@nixpkgs.nixlore.dev>
References: <390801@nixpkgs.nixlore.dev> <390801.patch.79e23a7c3722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390801#discussion_r2850156121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smfc/package.nix b/pkgs/by-name/sm/smfc/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "smfc";
> +  version = "3.8.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "petersulyok";
> +    repo = "smfc";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
