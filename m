From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] electron{-source,-bin,-chromedriver}: updates
Date: Tue, 22 Apr 2025 11:56:06 +0000
Message-ID: <398574.c2821092967@nixpkgs.nixlore.dev>
In-Reply-To: <398574@nixpkgs.nixlore.dev>
References: <398574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398574#issuecomment-2821092967
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-398574-to-release-24.11 origin/release-24.11
cd .worktree/backport-398574-to-release-24.11
git switch --create backport-398574-to-release-24.11
git cherry-pick -x 48c7c6a90473c410011c1a7d11edbcd8643efbf2 7aefc00532c224e5d233b59bf99907abb8b5fc1f 6372031f69e04e48efa6db7c137ac97f08776fb8 5b3e3e19f0b38019d76b6e0e4ec2012fe1d8cb4d 522a03b52640f7e1bdd60da818dfbb9a5ea37ad1 62fd038bf34c1124633e8ef986a36779e72ef35f 4307c98d6faa884d7647b5540b4a489ba0815732 6a7f7b7ba4c6a7236e5cf1eb6138b62d81a0e602 70b41fb797218129b4e16ea5bdfa886918d95852 f9b8a89d0efe741ce556b95955345324ea8fcafa 9a05999c03def2dff81992f545602af515f46b04 6ddfd4041e46f05ce04f0f45eeff801962fb9e43 6ff55fbed16a0856bbed7b39f140b51bc6c966dc d1e293cdf7db1556b90ee2cf18cf8be5072214c3 5def263fbedff5dc12d3c9d509f002b449ceac30 367b9ac665b72e9e40d6c339b02ede4924571c15 557ad0b3f71b4038e5a0616d9fc3e92a15a2210b d5b9cf4f81f555036651e824a7691369c5a7c679
```
