From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: new nixos-rebuild switch hang forever
Date: Sun, 03 Nov 2024 23:28:07 +0000
Message-ID: <353450.c2453618054@nixpkgs.nixlore.dev>
In-Reply-To: <353450@nixpkgs.nixlore.dev>
References: <353450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353450#issuecomment-2453618054
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you rollback to the previous working generation, disable the switch-ng, and rebuild on the same nixpkgs revision, then once again test if it hangs in the new generation?
