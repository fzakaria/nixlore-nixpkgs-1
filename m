From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dafny: 4.7.0 -> 4.8.0
Date: Mon, 30 Sep 2024 07:56:55 +0000
Message-ID: <340877.c2382377400@nixpkgs.nixlore.dev>
In-Reply-To: <340877@nixpkgs.nixlore.dev>
References: <340877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340877#issuecomment-2382377400
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The state of this package is getting worse. Now it does not compile to csharp anymore.
I do not think it is required, or due to this PR, but I wanted to leave a note here about that.


```
dafny build test.dfy 

Dafny program verifier finished with 4 verified, 0 errors
Failed to compile C# source code using 'dotnet build /home/layus/.cache/nixpkgs-review/pr-340877-3/test.csproj -o /home/layus/.cache/nixpkgs-review/pr-340877-3'. Command output was:
The command could not be loaded, possibly because:
  * You intended to execute a .NET application:
      The application 'build' does not exist.
  * You intended to execute a .NET SDK command:
      No .NET SDKs were found.

Download a .NET SDK:
https://aka.ms/dotnet-download

Learn about SDK resolution:
https://aka.ms/dotnet/sdk-not-found
```
