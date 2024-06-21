From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Fri, 21 Jun 2024 00:00:22 +0000
Message-ID: <318647.c2181747207@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2181747207
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also:
> 
> ```
> ❯ nix run .#nexusmods-app -- associate-nxm
> gio: file:///home/victor/my%20projects/nixpkgs/$out/bin/NexusMods.App: Error when getting information for file “/home/victor/my projects/nixpkgs/$out/bin/NexusMods.App”: No such file or directory
> ```

Huh, `associate-nxm` worked fine for me. I wonder if something from my system env is affecting this? :thinking:
