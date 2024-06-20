From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 10:16:09 +0000
Message-ID: <318647.c2180320190@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2180320190
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at nixpkgs manual https://nixos.org/manual/nixpkgs/stable/#packaging-a-dotnet-application

I can't see any flags around using `dotnet publish` instead of `dotnet build`. I have a feeling that wouldn't work well with nix's architecture?

I did spot `selfContainedBuild` though, wondering if that'd make any difference 🤔
