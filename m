From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich
Date: Fri, 03 Jan 2025 18:11:14 +0000
Message-ID: <370622.c2569629139@nixpkgs.nixlore.dev>
In-Reply-To: <370622@nixpkgs.nixlore.dev>
References: <370622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370622#issuecomment-2569629139
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

isnt that the same as https://github.com/NixOS/nixpkgs/issues/368968  which should have landed on recent nixos-unstable https://nixpkgs-tracker.ocfox.me/?pr=369042 ? 

As your build is still node22, it seems that you have not included that that bump (yet).
