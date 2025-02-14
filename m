From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: 3.5.9 -> 3.6.6
Date: Fri, 14 Feb 2025 13:37:46 +0000
Message-ID: <367347.c2659360149@nixpkgs.nixlore.dev>
In-Reply-To: <367347@nixpkgs.nixlore.dev>
References: <367347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367347#issuecomment-2659360149
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Branch has been updated with latest version of Morgen, 3.6.6

Please rebase, merge commits aren't allowed!
![image](https://github.com/user-attachments/assets/51d63f57-5176-477c-aec4-9e0f90ce9c6a)

```
# first drop the merge commit
git reset --hard HEAD~1

# then rebase your branch with official nixpkgs
git remote add upstream git@github.com:nixos/nixpkgs
git fetch --all
git rebase upstream/master

# and force push
git push -f
```
