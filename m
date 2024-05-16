From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update to 0.2024.05.07.08.02.stable_02
Date: Thu, 16 May 2024 18:17:19 +0000
Message-ID: <310969.c2115913251@nixpkgs.nixlore.dev>
In-Reply-To: <310969@nixpkgs.nixlore.dev>
References: <310969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310969#issuecomment-2115913251
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just read the guidelines and before I make other commits can you please elaborate on what can be improved on my commits ? do I need to be more precise ?

Please read this specific section here as well: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

```
(pkg-name): (from -> to | init at version | refactor | etc)

(Motivation for change. Link to release notes. Additional information.)
```

In your case, you should have had one commit, and it should have been named: `warp-terminal: 0.2024.04.16.08.02.stable_00 -> 0.2024.05.07.08.02.stable_02`

Since #308877 has already been merged, I will close this PR, wishing you luck on future PR's!
