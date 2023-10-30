From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Perl
Date: Mon, 30 Oct 2023 16:02:16 +0000
Message-ID: <264359.c1785536081@nixpkgs.nixlore.dev>
In-Reply-To: <264359@nixpkgs.nixlore.dev>
References: <264359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264359#issuecomment-1785536081
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`switch-to-configuration syntax is not valid:` is suspiscious. Try checking for corruption: `nix-store --verify --check-contents`.
