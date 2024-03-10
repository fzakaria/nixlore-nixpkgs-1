From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildDotnetModule` interprets the `executables` argument unexpectedly (installs all executables when `executables` is an empty list)
Date: Sun, 10 Mar 2024 07:04:05 +0000
Message-ID: <294661.c1987112985@nixpkgs.nixlore.dev>
In-Reply-To: <294661@nixpkgs.nixlore.dev>
References: <294661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294661#issuecomment-1987112985
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce 
```
[/tmp/tmp.XKTmIak63S ]
❤️ ➜ ls result/bin/
CodeCoverage.config           hello-world                          ThirdPartyNotices.txt
CodeCoverage.exe              libCoverageInstrumentationMethod.so  unit-tests
coverlet.collector.deps.json  libInstrumentationEngine.so          VanguardInstrumentationProfiler_x64.config
coverlet.collector.pdb        Microsoft.CodeCoverage.props         VanguardInstrumentationProfiler_x86.config
coverlet.collector.targets    Microsoft.CodeCoverage.targets
coverlet.core.pdb             ProductionBreakpoints_x64.config
```
