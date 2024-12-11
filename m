From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mobilizon: 4.1.0 -> 5.1.0
Date: Wed, 11 Dec 2024 14:32:22 +0000
Message-ID: <363711.c2536166171@nixpkgs.nixlore.dev>
In-Reply-To: <363711@nixpkgs.nixlore.dev>
References: <363711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363711#issuecomment-2536166171
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for taking a look at this. I didn't really have the time to update the definition in Nixpkgs, though I follow development and maintain a package definition off-tree.
> 
> I'm fine with backporting this to 24.11, even though does 5.1.0 includes a few new features.
> 
> The update script was supposed to be run with `nix run .#mobilizon.updateScript`, but I guess you invoked it in a more standard compliant way? I'd be happy to review a PR to make it more compliant (and complete, it only updates mix dependencies currently).

Thank you! I can look into providing a complete update script.
