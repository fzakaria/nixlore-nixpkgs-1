From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Fri, 31 May 2024 23:40:37 +0000
Message-ID: <270372.c2143118097@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2143118097
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you seen [this section](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dotnet.section.md?rgh-link-date=2024-05-31T23%3A36%3A34Z#generating-and-updating-nuget-dependencies-generating-and-updating-nuget-dependencies) of the nix dotnet guide?

I hadn't seen that, but I based my update script on looking through several other .NET package update scripts. And none of the other update scripts seem to be using the `dotnet restore` command. So I don't understand why it doesn't work for this package.

@NixOS/dotnet, are you able to help with this?
