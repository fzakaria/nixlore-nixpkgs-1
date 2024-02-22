From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 22 Feb 2024 22:29:04 +0000
Message-ID: <286522.c1960433519@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1960433519
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried kde2nix version of it. One problem I've noticed is that vivaldi crashes on startup:

```
λ vivaldi
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[0222/222556.689373:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0222/222556.689713:ERROR:process_memory_range.cc(75)] read out of range
fish: Job 1, 'vivaldi' terminated by signal SIGABRT (Abort)
```

Sorry if this has been reported or fixed already.
