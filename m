From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: pin to electron_33
Date: Fri, 31 Jan 2025 15:40:19 +0000
Message-ID: <378178.c2627645396@nixpkgs.nixlore.dev>
In-Reply-To: <378178@nixpkgs.nixlore.dev>
References: <378178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378178#issuecomment-2627645396
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reacting that fast and thank you even more so for taking the time to explain in the commit message why this is done as per our contributing guidelines :)

Note that this is technically breaking the `.override` pattern in nixpkgs, as version pins should usually happen in the `callPackage` invocation in `pkgs/top-level/all-packages.nix` and not in the derivation itself.
But this is fine for now and can be deferred to a treewide change when needed, especially given this violation is extremely common among electron dependants in nixpkgs.

tl;dr: thanks :)
