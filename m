From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: make it build with clang 19
Date: Sat, 21 Dec 2024 08:51:59 +0000
Message-ID: <366840.c2558053926@nixpkgs.nixlore.dev>
In-Reply-To: <366840@nixpkgs.nixlore.dev>
References: <366840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366840#issuecomment-2558053926
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 those are warnings only, the real failure is the last line of the ofBorg log:

```
error: building of '/nix/store/6y2kr2qcrjmknk7hz0sy2gmaplmgvhjk-wezterm-20240203-110809-5046fc22.drv^out' from .drv file timed out after 3600 seconds
```

Let me run a nixpkgs-review on all platforms as proof
