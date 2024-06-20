From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Thu, 20 Jun 2024 04:45:49 +0000
Message-ID: <289684.c2179795521@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#issuecomment-2179795521
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wrvsrx Like that?
```
nixpkgs.config.overlays = [
      (final: prev: {
        speechd =
          prev.speechd.override
          {
            speechd = pkgs.empty;
          };
      })
    ];
};
