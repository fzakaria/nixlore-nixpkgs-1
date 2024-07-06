From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Sat, 06 Jul 2024 20:47:15 +0000
Message-ID: <324183.c2211963310@nixpkgs.nixlore.dev>
In-Reply-To: <324183@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#issuecomment-2211963310
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you elaborate on why this much stuff is required in the outputs for this app? Can some of these not be linked via other inputs? Not particularly familiar with dotnet so I don't know much here

```console
$ tree ./results/avdump3
├── bin
│  └── avdump3
└── share
   └── avdump3
      ├── AVD3AniDBModule.dll
      ├── AVDump3CL
      ├── AVDump3CL.dll
      ├── AVDump3CL.exe
      ├── AVDump3CL.runtimeconfig.json
      ├── AVDump3Lib.dll
      ├── AVDump3NativeLib-aarch64.so
      ├── AVDump3NativeLib-x64.so
      ├── AVDump3NativeLib.dll
      ├── AVDump3UI.dll
      ├── BXmlLib.dll
      ├── ExtKnot.StringInvariants.dll
      ├── Ionic.Zlib.Core.dll
      ├── MediaInfo-aarch64.so
      ├── MediaInfo-x64.so
      ├── MediaInfo.dll
      ├── Microsoft.CodeAnalysis.CSharp.dll
      ├── Microsoft.CodeAnalysis.CSharp.Scripting.dll
      ├── Microsoft.CodeAnalysis.dll
      ├── Microsoft.CodeAnalysis.Scripting.dll
      ├── Microsoft.Extensions.DependencyInjection.Abstractions.dll
      ├── Microsoft.Extensions.DependencyInjection.dll
      ├── Microsoft.Extensions.Logging.Abstractions.dll
      ├── Microsoft.Extensions.Logging.dll
      ├── Microsoft.Extensions.Options.dll
      ├── Microsoft.Extensions.Primitives.dll
      ├── Newtonsoft.Json.dll
      ├── Serilog.dll
      └── Serilog.Extensions.Logging.dll
```
