From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval check not catching certain eval errors
Date: Mon, 12 May 2025 16:13:49 +0000
Message-ID: <397184.c2873179834@nixpkgs.nixlore.dev>
In-Reply-To: <397184@nixpkgs.nixlore.dev>
References: <397184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397184#issuecomment-2873179834
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I just came up with a pretty simple solution: `nix-instantiate` every `removed` attrpath, if `pkgs ? ${attrpath}` in the after checkout. Thoughts? Happy to implement. :)
