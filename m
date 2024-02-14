From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: dotnet format
Date: Wed, 14 Feb 2024 00:39:28 +0000
Message-ID: <288680.c1942910237@nixpkgs.nixlore.dev>
In-Reply-To: <288680@nixpkgs.nixlore.dev>
References: <288680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288680#issuecomment-1942910237
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant that `dotnet` itself comes with `dotnet-format`, you just need to run `dotnet format`. Or is there a difference between the two I did not notice?

There shouldn't be a difference [per upstream](https://github.com/dotnet/format?tab=readme-ov-file#how-to-use):

> `dotnet-format` is now part of the .NET 6 SDK. Invoking the `dotnet format` command will fix whitespace, code style, and analyzer issues by default.
