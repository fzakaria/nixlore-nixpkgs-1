From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Wed, 09 Apr 2025 12:06:59 +0000
Message-ID: <334680.rc2035227143@nixpkgs.nixlore.dev>
In-Reply-To: <334680.patch.694ea38b216c@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.patch.694ea38b216c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r2035227143
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -107,6 +107,43 @@ checkConfigError() {
> [...]
> +#TODO:
> +# - test empty definitions
> +# - test neseted records
> +# - test nested optional records
> +# - etc?
> +
> +
> +if false; then

```suggestion
```
