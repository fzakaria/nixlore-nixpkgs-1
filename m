From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stormlib: 9.22 -> 9.23
Date: Tue, 23 Apr 2024 01:29:28 +0000
Message-ID: <305444.c2071245293@nixpkgs.nixlore.dev>
In-Reply-To: <305444@nixpkgs.nixlore.dev>
References: <305444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305444#issuecomment-2071245293
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this has real impact, but raising just in case: When I try building smpq, the stormlib has a mismatch between version and the directory names: (9.22 vs 9.21)
```
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/rfmbh1vc8l536wbvlf2daq050r5xjd91-stormlib-9.22/Library/Frameworks/storm.framework
-- Installing: /nix/store/rfmbh1vc8l536wbvlf2daq050r5xjd91-stormlib-9.22/Library/Frameworks/storm.framework/Resources
-- Installing: /nix/store/rfmbh1vc8l536wbvlf2daq050r5xjd91-stormlib-9.22/Library/Frameworks/storm.framework/Versions
-- Installing: /nix/store/rfmbh1vc8l536wbvlf2daq050r5xjd91-stormlib-9.22/Library/Frameworks/storm.framework/Versions/9.21.0
-- Installing: /nix/store/rfmbh1vc8l536wbvlf2daq050r5xjd91-stormlib-9.22/Library/Frameworks/storm.framework/Versions/9.21.0/Resources
...
```
(it may well be an upstream issue, or irrelevant - feel free to ignore if everything works)
