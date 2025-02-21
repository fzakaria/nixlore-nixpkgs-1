From: "thomasschafer" <thomasschafer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scooter: missing builds for some platforms
Date: Fri, 21 Feb 2025 16:22:33 +0000
Message-ID: <383908.c2674993071@nixpkgs.nixlore.dev>
In-Reply-To: <383908@nixpkgs.nixlore.dev>
References: <383908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383908#issuecomment-2674993071
X-GitHub-Login: thomasschafer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi Thomas, I do not know why Hydra did not build the package for the platforms you mentioned. I don't think a build error caused this. Building on `x86_64-darwin` works, this is the platform that I am on.

Okay, so maybe this is an issue with Hydra itself? Strangely I can run `nix-shell -p scooter` on my darwin machine and it appears to pull down the correct version and run as expected, so I guess that means it is on nixpgs for `aarch64-darwin` (and presumably the other platforms too)?
