From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 3.1.1 -> 3.1.2
Date: Wed, 07 Feb 2024 09:12:44 +0000
Message-ID: <286818.c1931596548@nixpkgs.nixlore.dev>
In-Reply-To: <286818@nixpkgs.nixlore.dev>
References: <286818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286818#issuecomment-1931596548
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > darwin is [failing](https://logs.ofborg.org/?key=nixos/nixpkgs.286818&attempt_id=fb101c33-d9b0-4fe7-a558-ea38eedf55df) should be marked broken if not planning to fix.
> 
> Indeed, but this was not introduced by this update. I marked it as broken on darwin in a dedicated commit.

the python module needs to be marked broken as well: https://hydra.nixos.org/build/247921960
