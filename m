From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR 2.0.x not working
Date: Wed, 01 Nov 2023 22:23:08 +0000
Message-ID: <264896.c1789771493@nixpkgs.nixlore.dev>
In-Reply-To: <264896@nixpkgs.nixlore.dev>
References: <264896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264896#issuecomment-1789771493
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked for me last week. Some SteamVR component crashed during startup but that's sadly not abnormal and it did work as usual.

How are you installing steam? `programs.steam.enable`?

Which graphics driver, desktop environment and display server protocol is this? It worked on AMDGPU, i3 and X11 for me.
