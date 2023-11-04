From: "jptrzy" <jptrzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic Launcher gog's games won't install
Date: Sat, 04 Nov 2023 15:47:43 +0000
Message-ID: <262299.c1793480566@nixpkgs.nixlore.dev>
In-Reply-To: <262299@nixpkgs.nixlore.dev>
References: <262299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262299#issuecomment-1793480566
X-GitHub-Login: jptrzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By using:

```nix
(heroic.override {
  extraPkgs = (pkgs: [
    pkgs.unzip
  ]);
})
```

Everything started to work.
