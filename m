From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.constantdict: init at 2025.1.1; python312Packages.codepy: 2019.1 -> 2025.1; python312Packages.loopy: 2024.1 -> 2025.1
Date: Sun, 04 May 2025 10:50:45 +0000
Message-ID: <403091.c2849141272@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091#issuecomment-2849141272
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvm, fails in installCheckPhase
```
Running phase: installCheckPhase
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
Compilation failed
error: unknown target CPU 'generic'
Device cpu-generic-Intel(R) Core(TM) i7-6700K CPU @ 4.00GHz failed to build the program
```
