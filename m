From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mkdocs-awesome-pages-plugin
Date: Sat, 27 Jul 2024 16:52:17 +0000
Message-ID: <329191.c2254198504@nixpkgs.nixlore.dev>
In-Reply-To: <329191@nixpkgs.nixlore.dev>
References: <329191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329191#issuecomment-2254198504
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mcrocker Glad it helped, it can be rough to know where to start! 

Since the update has been merged to master only yesterday, but it's already in nixpkgs-unstable! When hydra has finished to run nixos tests, nixos-unstable will be updated to include the fix for mkdocs-awesome-plugin automatically. One can check which branches it hit already at https://nixpk.gs/pr-tracker.html?pr=330113
