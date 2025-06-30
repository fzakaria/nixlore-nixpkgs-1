From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Mon, 30 Jun 2025 13:45:59 +0000
Message-ID: <418299.c3019230015@nixpkgs.nixlore.dev>
In-Reply-To: <418299@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#issuecomment-3019230015
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eleloi @emaryn The ccusage-deps deriviation seems to be system dependent. 


Please refer to the [helix-gpt](https://github.com/NixOS/nixpkgs/blob/540e8fb1632be5afde393cc203bdb481313a32b8/pkgs/by-name/he/helix-gpt/package.nix) package and look at how it uses [per-system hashes](https://github.com/NixOS/nixpkgs/blob/540e8fb1632be5afde393cc203bdb481313a32b8/pkgs/by-name/he/helix-gpt/pin.json)


@happysalada Sorry for the ping, but it would be helpful if you could chime in with how you are generating the hashes for each system in the helix-gpt package? I'm not sure how to do that without actually running nix build on those systems.
