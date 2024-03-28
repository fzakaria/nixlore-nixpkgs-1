From: "x418" <x418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fprintd: skip PAM related checks as they are timing out
Date: Thu, 28 Mar 2024 07:21:56 +0000
Message-ID: <298491.c2024563837@nixpkgs.nixlore.dev>
In-Reply-To: <298491@nixpkgs.nixlore.dev>
References: <298491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298491#issuecomment-2024563837
X-GitHub-Login: x418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My flake is being odd. The PR reached the unstable channel and I have updated my flake, collected garbage, etc., but the build still fails locally for me. 

When looking at the logs of the failed derivation, I see the flags enabled

```shell
Running phase: checkPhase
mesonCheckPhase flags: --no-suite fprintd:TestPamFprintd
```
A bit confused as to why it's not working.
