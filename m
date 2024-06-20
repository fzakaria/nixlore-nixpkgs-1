From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 23:46:51 +0000
Message-ID: <318647.c2181736897@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2181736897
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How's this? I tried applying all the changes from the discussion above. `./result/bin/NexusMods.App` terminates immediately with exit code 0 on my machine. Also:

```
❯ nix run .#nexusmods-app -- associate-nxm
gio: file:///home/victor/my%20projects/nixpkgs/$out/bin/NexusMods.App: Error when getting information for file “/home/victor/my projects/nixpkgs/$out/bin/NexusMods.App”: No such file or directory
```
