From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_u-config:_0.33.1_=E2=86=92_0.34.0?=
Date: Sun, 06 Apr 2025 20:39:09 +0000
Message-ID: <396618.r2745262515@nixpkgs.nixlore.dev>
In-Reply-To: <396618@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618#pullrequestreview-2745262515
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly questions, to understand better the changes done

I noticed that @marcin-serwin has this in the `preCheck`, but I am not sure on how relevant it would be here:
```
    foundMakefile=1
    checkFlagsArray+=(CC=$CC)
```
