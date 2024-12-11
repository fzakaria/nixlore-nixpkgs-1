From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modrinth doesn't launch on unstable channel
Date: Wed, 11 Dec 2024 08:45:55 +0000
Message-ID: <359820.c2535176044@nixpkgs.nixlore.dev>
In-Reply-To: <359820@nixpkgs.nixlore.dev>
References: <359820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359820#issuecomment-2535176044
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Any idea if this could be nixpkgs related, or should I open an issue in Modrinth?
> 
> 
> 
> This is more likely to be a webkitgtk & NVIDIA issue rather than either us or Modrinth. It happens across all Tauri apps

Weird, cause I do Tauri development on my local machine and I'm able to compile and run using both a Nix derivation and Cargo directly. I will investigate webkitgtk further, I guess.
