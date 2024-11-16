From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] dotnet: november 2024 upgrades and infrastructure changes
Date: Sat, 16 Nov 2024 17:08:14 +0000
Message-ID: <355753.c2480668851@nixpkgs.nixlore.dev>
In-Reply-To: <355753@nixpkgs.nixlore.dev>
References: <355753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355753#issuecomment-2480668851
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cavalier` and `slskd` are due to unrelated packages being broken (`cava-0.10.2` and `nodejs-18.20.5` respectfully) so I think we can ignore them.

However `tests.writers.simple.fsharpNoNugetDeps` might be related to this and the logs show no signs of why:
```
test test-writers-fsharp-no-nuget-deps.fsx failed

```
