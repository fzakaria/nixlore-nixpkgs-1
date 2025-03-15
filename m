From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pavolctld: init at 1.0.1
Date: Sat, 15 Mar 2025 16:38:31 +0000
Message-ID: <381074.c2726774654@nixpkgs.nixlore.dev>
In-Reply-To: <381074@nixpkgs.nixlore.dev>
References: <381074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381074#issuecomment-2726774654
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure you did a `git commit --amend --reset-author` on both? As far as I can tell, both the author and committer email on the two commits are not correct.
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
commit b17694e3e071759ccc168e01af828a80b8f66cca ┃
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
tree 52ebe0b7359a662fc27be9413d48d67071c06ea4
parent 6f00ef5560c18caa7d4c98d6c08eed64315ee91e
author Tim Keller <tjkeller.xyz> 1739250996 -0600
committer Tim Keller <tjkeller.xyz> 1741450212 -0600

    pavolctld: init at 1.0.1

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
commit 6f00ef5560c18caa7d4c98d6c08eed64315ee91e ┃
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
tree d7fe236ee30a8d6fb687fcc882331ebd8235dc2d
parent 7c3f4d158bfe75750456635f11fb95d54ecc805d
author Tim Keller <tjkeller.xyz> 1739250580 -0600
committer Tim Keller <tjkeller.xyz> 1741450207 -0600

    maintainers: add tjkeller
```
