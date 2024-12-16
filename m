From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix: simplify overrides, move out libgit2 patches
Date: Mon, 16 Dec 2024 08:55:14 +0000
Message-ID: <363834.c2544974181@nixpkgs.nixlore.dev>
In-Reply-To: <363834@nixpkgs.nixlore.dev>
References: <363834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363834#issuecomment-2544974181
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After fixing static git, it seems that the make buildsystem for nix static breaks because too many arguments are passed. I will leave this part unfixed for now since it's not a new issue and we are in the process of switching to meson.
