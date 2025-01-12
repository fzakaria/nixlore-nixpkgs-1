From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] linux_xanmod, linux_xanmod_latest: 2025-01-11
Date: Sun, 12 Jan 2025 22:48:49 +0000
Message-ID: <373154.c2585950031@nixpkgs.nixlore.dev>
In-Reply-To: <373154@nixpkgs.nixlore.dev>
References: <373154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373154#issuecomment-2585950031
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah i am running it rn.
```
╰─ uname -a
Linux pointalpha 6.6.70-xanmod1 #1-NixOS SMP PREEMPT_DYNAMIC Tue Jan  1 00:00:00 UTC 1980 x86_64 GNU/Linux

```


So possibly its triggered by something by the build environment that is on stable aside the mentioned config settings in https://lore.kernel.org/all/3DB3A6D3-0D3A-4682-B4FA-407B2D3263B2@cloudflare.com/ .
But on that i am honestly unsure. So my suggestion is that we wait for 6.6.71 for backporting and ill create a manual backport for x.70 and x.71 once thats released
