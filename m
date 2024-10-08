From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}: ensure build can find the Swift overlay
Date: Tue, 08 Oct 2024 11:37:54 +0000
Message-ID: <346968.c2399604155@nixpkgs.nixlore.dev>
In-Reply-To: <346968@nixpkgs.nixlore.dev>
References: <346968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346968#issuecomment-2399604155
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dotnetCorePackages.{dotnet_8.sdk,sdk_9_0}.tests.aot` would test AOT compilation in both the binary and source SDKs.

I'm trying it on your branch, but I'm getting:

```
error: builder for '/nix/store/lfq3wbci4sxx7k9ximqnvs7kznms57ng-libiconv-107.drv' failed with exit code 137;
       last 4 log lines:
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/2xcdfxid23dplkmg7mrb9li0p6j5lcj4-source
       > source root is source
       For full logs, run 'nix log /nix/store/lfq3wbci4sxx7k9ximqnvs7kznms57ng-libiconv-107.drv'.
```
