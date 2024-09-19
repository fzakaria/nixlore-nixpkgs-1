From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nekoray: sing-box TUN doesn't work
Date: Thu, 19 Sep 2024 06:08:46 +0000
Message-ID: <337578.c2360058099@nixpkgs.nixlore.dev>
In-Reply-To: <337578@nixpkgs.nixlore.dev>
References: <337578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337578#issuecomment-2360058099
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Setting capabilities also doesn't seem to work:
> 
> It's not there. The store path won't have capabilities, but a wrapper is created in `/run/wrappers/bin`, and added to the `PATH` before other default paths.
> 
> However, setting capabilities still won't simply work, as nekoray is searching for cores in the same directory:
> 
> https://github.com/NixOS/nixpkgs/blob/99dc8785f6a0adac95f5e2ab05cc2e1bf666d172/pkgs/by-name/ne/nekoray/package.nix#L117-L119
> 
> I'll try to patch it to spawn core from PATH, not sure if that will work though. I can write a NixOS module afterwards.

in case you'll write NixOS module - can we ask nix-community about home-manager module?
