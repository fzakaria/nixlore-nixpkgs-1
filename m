From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Windmill 1.410.3 -> 1.474.0
Date: Fri, 07 Mar 2025 09:35:19 +0000
Message-ID: <387629.c2705969836@nixpkgs.nixlore.dev>
In-Reply-To: <387629@nixpkgs.nixlore.dev>
References: <387629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387629#issuecomment-2705969836
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks good. Did you consider using importcargolock to not have to commit the lockfile every time ?

I explored that change at the start but couldn't get it to work with [nix-update](https://github.com/Mic92/nix-update) and didn't dig deeper. Then considered it out of scope.  
Maybe I misinterpreted the documentation, I can take another look for the next update.
