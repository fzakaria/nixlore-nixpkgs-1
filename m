From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/glance: glance-start-pre: install: invalid user 'glance'
Date: Wed, 21 May 2025 11:25:50 +0000
Message-ID: <409348.c2897592509@nixpkgs.nixlore.dev>
In-Reply-To: <409348@nixpkgs.nixlore.dev>
References: <409348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-2897592509
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses `$USER` which is provided by systemd using DynamicUser IIUC, I expect it to work without secrets too

The NixOS test, which had a machine with only `services.glance.enable = true` config also passes

Can you share the config for a minimal repro please? I'll try to look into this more deeply a few days later, I'm a bit busy right now
