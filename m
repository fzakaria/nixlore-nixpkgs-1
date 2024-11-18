From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] home-assistant: 2024.11.1 -> 2024.11.2
Date: Mon, 18 Nov 2024 02:56:58 +0000
Message-ID: <356272.c2481837543@nixpkgs.nixlore.dev>
In-Reply-To: <356272@nixpkgs.nixlore.dev>
References: <356272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356272#issuecomment-2481837543
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-356272-to-release-24.11 origin/release-24.11
cd .worktree/backport-356272-to-release-24.11
git switch --create backport-356272-to-release-24.11
git cherry-pick -x c855128e2c38e17671a531ac8db499924ea2fcf8 c7d2c63edcb0e2f10d0ab04c90fa2b3a97fbef25 ebcfdd33a881af5e31e27bebee1ce8f40668db92 5df1fa7cf13b7dca4365ba4dfda8e99f4650f2eb aea2b6e78b90aa211a81334f33b93c3546ce4981 7ca2b22e0304ac97b4f17a4ad096d71ac268ae3a f6b0feb52a53e93f04aee6db2f97055af77bb3c9 2bc5df61c98ad32b30dd182abc2f8efeafbaf648 1aa92a20d3731a099065190f66eeb9f60cbc0b30 dba35aad7da969e6614de58cfa7bb63d71e9ad33 ec253b77f760a470a8569a082a4cfab6171a1584 eb7011c54a432fe8c5735e12c644a28c15ec3935 b82d026543d51fe1443f758ced916ba88beef946
```
