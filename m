From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {dosbox,dosbox-x}: Fix modem & IPX support, fix crash with Windows 3.0
Date: Thu, 30 Nov 2023 16:21:27 +0000
Message-ID: <271207.c1834097700@nixpkgs.nixlore.dev>
In-Reply-To: <271207@nixpkgs.nixlore.dev>
References: <271207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271207#issuecomment-1834097700
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worth noting that the current release of `dosbox-x` in nixpkgs can't boot Windows and leads to

```
*** stack smashing detected ***: terminated
Aborted (core dumped)
```

The current latest commit of dosbox-x doesn't have this issue, might be worth updating to it too in this PR
