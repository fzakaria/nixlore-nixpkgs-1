From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}: ensure build can find the Swift overlay
Date: Tue, 08 Oct 2024 12:47:34 +0000
Message-ID: <346968.c2399753201@nixpkgs.nixlore.dev>
In-Reply-To: <346968@nixpkgs.nixlore.dev>
References: <346968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346968#issuecomment-2399753201
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `dotnetCorePackages.{dotnet_8.sdk,sdk_9_0}.tests.aot` would test AOT compilation in both the binary and source SDKs.

Thanks, but `dotnetCorePackages.dotnet_8.sdk.tests` doesn’t appear to have AOT tests. I’m on staging as of last night.

```
nix-repl> dotnetCorePackages.dotnet_8.sdk.tests.
dotnetCorePackages.dotnet_8.sdk.tests.console
dotnetCorePackages.dotnet_8.sdk.tests.publish
dotnetCorePackages.dotnet_8.sdk.tests.self-contained
dotnetCorePackages.dotnet_8.sdk.tests.single-file
dotnetCorePackages.dotnet_8.sdk.tests.version
dotnetCorePackages.dotnet_8.sdk.tests.web
```

Should I do dotnet_9 and sdk_9_0?
