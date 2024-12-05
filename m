From: "rohanssrao" <rohanssrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumafly: use dotnet sdk 9 as sdk 7 has been marked insecure
Date: Thu, 05 Dec 2024 14:03:36 +0000
Message-ID: <360640.c2520414888@nixpkgs.nixlore.dev>
In-Reply-To: <360640@nixpkgs.nixlore.dev>
References: <360640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360640#issuecomment-2520414888
X-GitHub-Login: rohanssrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird Appreciate it! I guess I shouldn't have synced the fork between my commits because I had to clone to a depth of 230 which took a while lol.
I did `git reset --hard <first_commit>`, made my changes again, then did
```sh
git add pkgs/by-name/lu/lumafly/package.nix
git commit --amend --no-edit
git push --force
```
and that worked!
