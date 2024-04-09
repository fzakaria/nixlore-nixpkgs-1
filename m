From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: support using system fonts in Steam interface
Date: Tue, 09 Apr 2024 04:02:26 +0000
Message-ID: <302591.c2044108407@nixpkgs.nixlore.dev>
In-Reply-To: <302591@nixpkgs.nixlore.dev>
References: <302591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302591#issuecomment-2044108407
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, `extraPkgs` should be a function, not a list. ~~I'm not sure why it went through despite cherry-picking the change into the nixpkgs used by my config 😕~~ Edit: got tarball-ttl'd 🤦
