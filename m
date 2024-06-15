From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hn-text: init at 0.1.4
Date: Sat, 15 Jun 2024 17:54:58 +0000
Message-ID: <316883.c2170424205@nixpkgs.nixlore.dev>
In-Reply-To: <316883@nixpkgs.nixlore.dev>
References: <316883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316883#issuecomment-2170424205
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for adding it @Guanran928 . I would like to add it to hn-text readme that it can be installed via nix with something like:
> 
> **nix-env -iA nixpkgs.hn-text**
> 
> Can you confirm this is correct? (Im not familiar with Nix, but found the command from another project :) )

Yes, that is correct in most cases.

Also note that `hn-text` is not completely available in nixpkgs yet, you have to wait a few days until the package lands in nixos unstable. and it needs a backport in nixos stable.

https://nixpk.gs/pr-tracker.html?pr=316883
