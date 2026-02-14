From: "Geobert" <Geobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tide configure not present in $PATH
Date: Sat, 14 Feb 2026 14:59:06 +0000
Message-ID: <284624.c3902030592@nixpkgs.nixlore.dev>
In-Reply-To: <284624@nixpkgs.nixlore.dev>
References: <284624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284624#issuecomment-3902030592
X-GitHub-Login: Geobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I searched the logs and it’s due to `tide: command not found` but I have tide in the `plugins` section of `fish` home-manager configuration, so maybe it is a bid too early?

EDIT: found a solution [here](https://github.com/milhamh95/nix-config/blob/64cc3765edd4eb77f066c53b17c7842a8fee8ce0/common/home-manager.nix#L39)
