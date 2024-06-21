From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Fri, 21 Jun 2024 00:12:02 +0000
Message-ID: <318647.c2181757502@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2181757502
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `./result/bin/NexusMods.App` terminates immediately with exit code 0 on my machine

> #### I can't figure out how to launch the UI
> 
> `nix run .#nexusmods-app -- --help` works fine, and some other commands like `nix run .#nexusmods-app -- associate-nxm`.
> 
> However `nix run .#nexusmods-app` and `nix run .#nexusmods-app -- as-main-ui` both do nothing.
> 
> I suspect I am missing something or hitting an upstream bug?

I wonder if https://github.com/Nexus-Mods/NexusMods.App/pull/1345 or some other upstream issue/pr is related?
