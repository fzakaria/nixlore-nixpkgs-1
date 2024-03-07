From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_9: init at 9.0.0-preview.1
Date: Thu, 07 Mar 2024 15:37:51 +0000
Message-ID: <290636.c1983781203@nixpkgs.nixlore.dev>
In-Reply-To: <290636@nixpkgs.nixlore.dev>
References: <290636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290636#issuecomment-1983781203
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GGG-KILLER thanks for testing.  I wrote a test for aspnetcore (see #290636), but I wasn't able to reproduce those warnings.  Can you tell me about the project you're publishing there?

I pretty much just did the following:

    dotnet new webapi
    dotnet restore --force
    dotnet build
    dotnet publish -r linux-x64 -c Release

I did have some env vars (DOTNET_ROOT) dirtying my shell, so I'll re-test it without them in a bit.
