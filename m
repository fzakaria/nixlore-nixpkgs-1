From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geo-activity-playground: init and init several deps for it
Date: Thu, 30 May 2024 20:17:44 +0000
Message-ID: <277386.rc1621383356@nixpkgs.nixlore.dev>
In-Reply-To: <277386.patch.cdc49f207292@nixpkgs.nixlore.dev>
References: <277386@nixpkgs.nixlore.dev> <277386.patch.cdc49f207292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277386#discussion_r1621383356
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vegafusion/default.nix b/pkgs/development/python-modules/vegafusion/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "vegafusion";
> +  version = "1.5.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "hex-inc";
> +    repo = "vegafusion";
> +    rev = "v1.5.1";

```suggestion
    rev = "v${version}";
```
