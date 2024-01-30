From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yazi
Date: Tue, 30 Jan 2024 09:36:30 +0000
Message-ID: <284871.c1916431391@nixpkgs.nixlore.dev>
In-Reply-To: <284871@nixpkgs.nixlore.dev>
References: <284871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284871#issuecomment-1916431391
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be solved with the next `staging` merge because [rust 1.75.0 is already in staging](https://github.com/NixOS/nixpkgs/pull/277550).

Edit: Ah, this was filed for stable nixos. I am not sure what the update policy for the rust toolchain for stable channels is... @NixOS/rust (not sure whether this is how team-pinging works, that's why I am adding @figsoda here as well).

For the record: `yazi` builds fine on `master` for me (as of be1ced463b47bc7ce248842a58709194b063f5e5).
