From: "IntentionalEntropy" <IntentionalEntropy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: update hash
Date: Tue, 11 Jun 2024 19:54:08 +0000
Message-ID: <318699.c2161502751@nixpkgs.nixlore.dev>
In-Reply-To: <318699@nixpkgs.nixlore.dev>
References: <318699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318699#issuecomment-2161502751
X-GitHub-Login: IntentionalEntropy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am really new to NixOS and programming in general so sorry if I am being stupid here.

when I put:

  environment.systemPackages = [
    pkgs.obsidian
  ];

In my configuration.nix it used to build without issue but after this commit was merged last night I couldn't rebuild.  If I remove obsidian from my systemPackages it builds without issue. I am trying to figure out how to get it to rebuild with obsidian any help would be greatly appreciated.

Edit: sorry I am also new to using github someone opened an issue for it properly  #319068 this is the exact symptoms I get but I am on unstable and it doesn't look like the fix for this is on that branch yet. Thankfully, jarrodsfarrell posted a solution in there for unstable builds :)
