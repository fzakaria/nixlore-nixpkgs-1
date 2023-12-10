From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: 01.08.00.62 -> 01.08.01.57
Date: Sun, 10 Dec 2023 17:55:20 +0000
Message-ID: <273350.c1849034274@nixpkgs.nixlore.dev>
In-Reply-To: <273350@nixpkgs.nixlore.dev>
References: <273350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273350#issuecomment-1849034274
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was going to test with this, but couldn't get it going... 
`nix --extra-experimental-features "nix-command flakes" profile install github:cab404/nixpkgs#cab/bambu-1.8.1.57 bambu-studio`

So tested with this instead and can confirm no more `edit filament` crashes. Looks good! :rocket: 
```sh
git clone https://github.com/cab404/nixpkgs --depth 1 -b cab/bambu-1.8.1.57 cab-bambu-nixpkgs \
    && cd cab-bambu-nixpkgs \
    && nix-build -A bambu-studio \
    && result/bin/bambu-studio
```
