From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve language coverage of passthru.tests for dotnet sdks
Date: Sun, 05 Jan 2025 01:31:59 +0000
Message-ID: <370789.c2571463560@nixpkgs.nixlore.dev>
In-Reply-To: <370789@nixpkgs.nixlore.dev>
References: <370789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370789#issuecomment-2571463560
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER

Ah, I see.  6.0.4xx has the FSharp.Core package embedded:
```
result/share/dotnet/sdk/6.0.428/FSharp/library-packs/FSharp.Core.6.0.7.nupkg
```
But 6.0.1xx doesn't.  I've just disabled those tests for now on < 6.0.400.

> Also, doesn't need to be done here, but it'd be nice to put the full package name into the test like testers.testVersion does so it's easier to debug:

I did this too.
