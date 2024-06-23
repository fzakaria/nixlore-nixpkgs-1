From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeamViewer 15.49.2: Window for remote connection does not appear
Date: Sun, 23 Jun 2024 15:31:51 +0000
Message-ID: <321333.c2185055300@nixpkgs.nixlore.dev>
In-Reply-To: <321333@nixpkgs.nixlore.dev>
References: <321333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321333#issuecomment-2185055300
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @leon-erd 
awesome! 
I'm just gonna answer you here for anyone who is also interested:
- There is a handbook (https://nixos.org/manual/nixpkgs/unstable) which has a whole chapter about contributing to `nixpkgs` 
- There is https://discourse.nixos.org which helps a lot (just search for it or ask a question there)
- It helped me a lot to look at how other packages are packed. Just clone `nixpkgs` and look at how similar services or programs are packaged
- There is a matrix https://matrix.to/#/#community:nixos.org

Generally just start small. Find some nixpkgs which you'd like to see upgraded and update the version and hash and build it locally in your nixpkgs repo and submit a pull request ;-)

If you still have trouble, just ask again on discourse (Im [gador](https://discourse.nixos.org/u/gador/summary) there, too) and we'll go from there :+1:
