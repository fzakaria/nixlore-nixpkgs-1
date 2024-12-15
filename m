From: "alexnils" <alexnils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] 6.4.22 --> 6.4.25
Date: Sun, 15 Dec 2024 18:32:09 +0000
Message-ID: <365270.c2543992821@nixpkgs.nixlore.dev>
In-Reply-To: <365270@nixpkgs.nixlore.dev>
References: <365270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365270#issuecomment-2543992821
X-GitHub-Login: alexnils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's odd, but it explains why I got this message when doing `git rebase --onto origin/master HEAD~1`:

```
dropping 3ecb13ed99c920fb0f01699f2505bf1bb5b53197 praat: 6.4.22 -> 6.4.25 -- patch contents already upstream
Successfully rebased and updated refs/heads/patch-1.
```

Do you have any idea on what I should do?
