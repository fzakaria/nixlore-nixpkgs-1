From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.fileset.gitTracked: Allow clones of shallow repositories
Date: Wed, 31 Jan 2024 18:27:49 +0000
Message-ID: <285301.rc1473284243@nixpkgs.nixlore.dev>
In-Reply-To: <285301.patch.6558e8917779@nixpkgs.nixlore.dev>
References: <285301@nixpkgs.nixlore.dev> <285301.patch.6558e8917779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285301#discussion_r1473284243
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -1439,6 +1439,16 @@ if [[ -n "$fetchGitSupportsSubmodules" ]]; then
>  fi
>  rm -rf -- *
>  
> +# shallow = true is not supported on all Nix versions

```suggestion
# shallow = true is not supported on all Nix versions
# and older versions don't support shallow clones at all
```
