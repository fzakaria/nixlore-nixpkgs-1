From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Tue, 20 May 2025 17:05:56 +0000
Message-ID: <405607.c2895224115@nixpkgs.nixlore.dev>
In-Reply-To: <405607@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#issuecomment-2895224115
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've pushed all the requested changes. As noted:

- the nixos module chooses its php version defined by the davis package
- override the php version at the interface level in all-packages.nix rather than depend on it in the package itself [as per the docs](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults)

There are no more changes from my side, ready for final review and commit.
