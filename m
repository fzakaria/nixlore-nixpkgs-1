From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: setup-hook.sh: unify indentation
Date: Mon, 19 Aug 2024 15:56:23 +0000
Message-ID: <335679.c2296911783@nixpkgs.nixlore.dev>
In-Reply-To: <335679@nixpkgs.nixlore.dev>
References: <335679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335679#issuecomment-2296911783
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like tabs but I doubt we have consensus for them in Nixpkgs (especially as they break Nix).

I’m not sure we even have a consensus on 2 vs. 4 spaces for indentation of Bash code. I tend to use 2 spaces for consistency with Nix (especially when mixed in `.nix` files, 4 space indentation just looks wrong), but I think stdenv tends towards 4 spaces. Probably you can just pick whatever you prefer (but I do think that it’s a shame for Bash‐in‐`.nix` and `.sh` files to have different standards, and I do think that mixing 2‐space indentation with 4‐space Bash indentation in a `.nix` file is awful, so my personal preference is 2).
