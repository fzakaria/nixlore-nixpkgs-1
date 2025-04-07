From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: SCHED_DEBUG is removed in 6.15
Date: Mon, 07 Apr 2025 23:24:25 +0000
Message-ID: <395557.c2784849421@nixpkgs.nixlore.dev>
In-Reply-To: <395557@nixpkgs.nixlore.dev>
References: <395557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395557#issuecomment-2784849421
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The functionality was made unconditional. I believe that means it's always enabled?

https://lore.kernel.org/lkml/Z96PbgNRBu_LYr7t@gmail.com/

```
Ingo Molnar (6):
      sched/debug: Change SCHED_WARN_ON() to WARN_ON_ONCE()
      sched/debug: Make 'const_debug' tunables unconditional __read_mostly
      sched/debug: Make CONFIG_SCHED_DEBUG functionality unconditional
      sched/debug, Documentation: Remove (most) CONFIG_SCHED_DEBUG references from documentation
      sched/debug: Remove CONFIG_SCHED_DEBUG from self-test config files
      sched/debug: Remove CONFIG_SCHED_DEBUG
```
