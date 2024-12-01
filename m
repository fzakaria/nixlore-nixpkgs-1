From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Sun, 01 Dec 2024 23:49:42 +0000
Message-ID: <358078.c2510311011@nixpkgs.nixlore.dev>
In-Reply-To: <358078@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#issuecomment-2510311011
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Ok, sounds good.

I think I will go back to the `outputHashes` method I had working initially, because it looks like the method to calculate the resulting `cargoHash` is more complex than just getting the hash of the single external crate's git repo.

And since it would be reusing most of the logic from this already, I think it would also be more simple to keep with the custom script to update the `fetchFromGitHub` as well.

I'll reformat with `nixfmt` and force-push that.
