From: "Damianu" <Damianu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Sun, 27 Oct 2024 21:39:18 +0000
Message-ID: <285941.c2440184112@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2440184112
X-GitHub-Login: Damianu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Any progress on this? Nyx doesn't build anymore and I couldn't get binary version of godot running either(It refuses to recognise opengl drivers).
> 
> Maybe you shouldn't package it yourself, you should try his nixpkgs

I tried, I just didn't use their binary cache as I couldn't get it to work without using their module (which is not something I want to do).

Anyway, I managed to get official binary version working, here's the flake if it helps anyone:
https://github.com/Damianu/godot4-bin

I tested only if simple Console.WriteLine works from C# - didn't test launching with wayland flag yet either.
