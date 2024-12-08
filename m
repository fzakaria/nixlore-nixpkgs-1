From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: default to source-built sdk/runtimes
Date: Sun, 08 Dec 2024 01:21:00 +0000
Message-ID: <363008.c2525369352@nixpkgs.nixlore.dev>
In-Reply-To: <363008@nixpkgs.nixlore.dev>
References: <363008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363008#issuecomment-2525369352
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should prefer the latest version whenever possible for `dotnet-{sdk,runtime,aspnetcore}`, even if there aren't changes to the runtime, we can still end up benefiting from some patches that improve performance or similar things.

Given that from .NET 9 onwards they *should* have source builds for every X.Y.Z00 version, we should be able to keep the source-build for a while.

Since the runtime doesn't have those release channels, maybe we can use the source-build for them and then use the binary one for the SDK?
