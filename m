From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Deprecation detection mechanism for NixOS module options
Date: Mon, 16 Jun 2025 11:04:30 +0000
Message-ID: <416984.c2976113175@nixpkgs.nixlore.dev>
In-Reply-To: <416984@nixpkgs.nixlore.dev>
References: <416984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416984#issuecomment-2976113175
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated to the issue, but you should be using `lib.mkMerge` (not `//`) in the module system.



> Being able to reuse configuration across work and home; servers, laptops, and desktops; or any other combination of use cases; is one of the great strengths of NixOS.

I somewhat disagree in that people take it too far by trying to write modules that do too much. This might be one of them.

To be clear, the deprecation mechanism is not for backwards compatibility, it's to give a full release cycle before removing the option.
