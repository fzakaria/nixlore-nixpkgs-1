From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various VSCode / VSCodium extension themes
Date: Fri, 19 Jan 2024 21:13:28 +0000
Message-ID: <280941.c1901122827@nixpkgs.nixlore.dev>
In-Reply-To: <280941@nixpkgs.nixlore.dev>
References: <280941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280941#issuecomment-1901122827
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I already squashed the further 5 commits related to the `maintainers` attribute, what I did is the following:
```
git rebase -i HEAD~5

Change "pick" to "edit" for each one of the 5 commits
Edit one by one default.nix and append the missing maintainers attribute to the related vscode theme
git commit --all --amend --no-edit
git rebase --continue (to edit the code for the next commit I tagged from "pick" to "edit")
```
I found this method very easy to use. Now commits should be fixed.
