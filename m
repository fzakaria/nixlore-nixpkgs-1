From: "arut-plus" <arut-plus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pamixer
Date: Sun, 23 Feb 2025 19:00:59 +0000
Message-ID: <383727.c2677063604@nixpkgs.nixlore.dev>
In-Reply-To: <383727@nixpkgs.nixlore.dev>
References: <383727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383727#issuecomment-2677063604
X-GitHub-Login: arut-plus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you please tell me what exactly you did to make the build work, I just don't really understand (I'm new to NixOS).
> 
> If you use flakes you need to add this as a flake input: master.url = "github:nixos/nixpkgs/master" and after that you can install the package from master by adding inputs.master.legacyPackages.${pkgs.system}.pamixer to your environment.systemPackages.

Okay, I got it, thank you very much. 💟
