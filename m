From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdhtml: init at 0.2.2
Date: Fri, 20 Oct 2023 15:31:44 +0000
Message-ID: <261671.c1772961012@nixpkgs.nixlore.dev>
In-Reply-To: <261671@nixpkgs.nixlore.dev>
References: <261671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261671#issuecomment-1772961012
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you have the commits in the wrong order. Other than that, it looks good to me.

I don't think it's obligatory just yet, but a lot of packages tend to go into the new `by-name` package location, instead of `all-packages.nix`. This will become obligatory at some point. You can try it out if you'd like: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
