From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Sat, 08 Jun 2024 18:50:20 +0000
Message-ID: <317959.c2156138551@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#issuecomment-2156138551
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that's really it as the `master` branch in my local repo hasn't moved on:

```sh
git log --oneline master..HEAD
  d42bb3333f78 (HEAD -> treewide-cleanup-meta-description, origin/treewide-cleanup-meta-descriptio  n) treewide: Improve wording of meta.description
  ce8e26495cf1 treewide: Remove the definite article from meta.description
  84b5eb1d233e treewide: Remove indefinite article from meta.description
  c4182ec375eb treewide: Remove ending period from meta.description
```

When running `./maintainers/scripts/rebuild-amount.sh --print HEAD~4` the following error is printed:
```sh
error: syntax error, unexpected PATH_END, expecting DOLLAR_CURLY

       at /var/folders/h0/948x8bgn0kd7b1d7hf0bnlr00000gp/T/nix-rebuild-amount-FKM2cs8b:2:73:

            1|         let
            2|           lib = import /var/folders/h0/948x8bgn0kd7b1d7hf0bnlr00000gp/T//nix-rebuild-amount-r1Ymbr2y/lib;
````
