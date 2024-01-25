From: "Elserjo" <Elserjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdfview: fix missing translations
Date: Thu, 25 Jan 2024 17:44:24 +0000
Message-ID: <283796.c1910696592@nixpkgs.nixlore.dev>
In-Reply-To: <283796@nixpkgs.nixlore.dev>
References: <283796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283796#issuecomment-1910696592
X-GitHub-Login: Elserjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Stupid question: does this change the output size in a noticeable way (hopefully not)?

With translations:
```
[serg@nixos nixpkgs] $ du -hs result/
4,7M    result/
```

Without:
```
[serg@nixos nixpkgs] $ du -hs result/3,3M    result/
```

> Could you please maybe squash the commits and put `qpdfview: ` prefix in each commit message? This is in the guidelines, and it does get used by the tooling like ofBorg to determine what to build as CI.

Of course, sorry for this, my bad.
