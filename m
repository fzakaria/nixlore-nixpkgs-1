From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: 4.0.5455 -> 4.0.5700
Date: Tue, 11 Jun 2024 09:26:02 +0000
Message-ID: <310237.c2160230675@nixpkgs.nixlore.dev>
In-Reply-To: <310237@nixpkgs.nixlore.dev>
References: <310237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310237#issuecomment-2160230675
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310237` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- azure-functions-core-tools
```
azure-functions-core-tools> Fixing up native binaries...
azure-functions-core-tools> Found binary: /build/tmp.gk4jGDjlIM/.nuget/packages/microsoft.azure.functions.powershellworker.ps7.0/4.0.3148/contentFiles/any/any/workers/powershell/7/Microsoft.Azure.Functions.PowerShellWorker, fixing it up...
azure-functions-core-tools> Found binary: /build/tmp.gk4jGDjlIM/.nuget/packages/microsoft.azure.functions.dotnetisolatednativehost/1.0.8/contentFiles/any/any/workers/dotnet-isolated/bin/FunctionsNetHost, fixing it up...
azure-functions-core-tools> Found binary: /build/tmp.gk4jGDjlIM/.nuget/packages/microsoft.azure.functions.dotnetisolatednativehost/1.0.8/contentFiles/any/any/workers/dotnet-isolated/bin/FunctionsNetHost.dbg, fixing it up...
azure-functions-core-tools> patchelf: patchelf.cc:1095: void setSubstr(std::string&, unsigned int, const std::string&): Assertion `pos + t.size() <= s.size()' failed.
azure-functions-core-tools> /nix/store/ijh58vlkf1jigybaxp7c0mc75sqb5d1m-dotnet-configure-hook/nix-support/setup-hook: line 57:  2729 Aborted                 (core dumped) patchelf --add-needed libicui18n.so --add-needed libicuuc.so --add-needed libz.so --add-needed libssl.so "$binary"
```
