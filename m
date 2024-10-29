From: "solitudealma" <solitudealma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Tue, 29 Oct 2024 06:28:03 +0000
Message-ID: <285941.c2443319060@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2443319060
X-GitHub-Login: solitudealma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Any progress on this? Nyx doesn't build anymore and I couldn't get binary version of godot running either(It refuses to recognise opengl drivers).
> > 
> > 
> > Maybe you shouldn't package it yourself, you should try his nixpkgs
> 
> I tried, I just didn't use their binary cache as I couldn't get it to work without using their module (which is not something I want to do).我尝试过，我只是没有使用他们的二进制缓存，因为如果不使用他们的模块我就无法让它工作（这不是我想做的事情）。
> 
> Anyway, I managed to get official binary version working, here's the flake if it helps anyone: https://github.com/Damianu/godot4-bin
> 
> I tested only if simple Console.WriteLine works from C# - didn't test launching with wayland flag yet either.

This is a long process. I think you can use gdscript for the time being. Most tutorials are based on this. Of course, you may be an experienced game developer, but this does not affect you.
