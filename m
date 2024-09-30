From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Mon, 30 Sep 2024 20:59:27 +0000
Message-ID: <344875.c2384134754@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2384134754
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the missing `atk` lib, it's a bit different now:

```
❯ ./result/bin/workspacesclient

(workspacesclient:2420294): GLib-GIO-ERROR **: 22:58:48.023: No GSettings schemas are installed on the system
fish: Job 1, './result/bin/workspacesclient' terminated by signal SIGTRAP (Trace or breakpoint trap)
❯
```
