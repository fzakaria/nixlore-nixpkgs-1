From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 12:55:59 +0000
Message-ID: <413207.c2930571477@nixpkgs.nixlore.dev>
In-Reply-To: <413207@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#issuecomment-2930571477
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I filled them in using `nix hash convert` and the values from GitHub.

I have function in fish to quickly check hashes
`checkHash = "nix hash to-sri --type sha256 $(nix-prefetch-url --unpack $argv)"`

I just have to provide the URL to download and it will spit out the hash that the package has in the end
