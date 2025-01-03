From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bk7231tools: init at 2.0.2
Date: Fri, 03 Jan 2025 02:13:17 +0000
Message-ID: <363371.rc1901420497@nixpkgs.nixlore.dev>
In-Reply-To: <363371.patch.b24892b5b2a0@nixpkgs.nixlore.dev>
References: <363371@nixpkgs.nixlore.dev> <363371.patch.b24892b5b2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363371#discussion_r1901420497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-datastruct/default.nix b/pkgs/development/python-modules/py-datastruct/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "py-datastruct";
> +  version = "1.1.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "kuba2k2";
> +    repo = "datastruct";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
