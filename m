From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nixVersions.nix_2_26: fix self_attribute_name and src hash
Date: Wed, 25 Jun 2025 15:03:54 +0000
Message-ID: <419907.c3005127186@nixpkgs.nixlore.dev>
In-Reply-To: <419907@nixpkgs.nixlore.dev>
References: <419907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419907#issuecomment-3005127186
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 This is why your patch for nix_2_26 did not apply in #419590 / 639ad310605baa85093cdb0692759aedaaa02780 -- the hash was for nix_2_28.
