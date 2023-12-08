From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/syncthing: respect the dataDir option"
Date: Fri, 08 Dec 2023 09:40:05 +0000
Message-ID: <272850.c1846863513@nixpkgs.nixlore.dev>
In-Reply-To: <272850@nixpkgs.nixlore.dev>
References: <272850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272850#issuecomment-1846863513
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think implementing the suggested change is more feasible than reverting the previous one, waiting the revert PR (this one) to be merged, then creating a new PR to guard the breaking change behind a `stateVersion` comparison.
