From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: warp-terminal
Date: Wed, 13 Mar 2024 17:15:46 +0000
Message-ID: <295553.c1995048495@nixpkgs.nixlore.dev>
In-Reply-To: <295553@nixpkgs.nixlore.dev>
References: <295553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295553#issuecomment-1995048495
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ciflire On master, building it works fine for me without updating anything. Git diff shows nothing, and I ran `nix-build -A warp-terminal --check` to make sure that it wasn't cached or something. Could you try pulling and trying again? I'm not sure where the issue could be.
