From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: unnecessary kio build input
Date: Wed, 28 May 2025 17:16:10 +0000
Message-ID: <411721.c2917059701@nixpkgs.nixlore.dev>
In-Reply-To: <411721@nixpkgs.nixlore.dev>
References: <411721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411721#issuecomment-2917059701
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this certainly does wonders for the closure size:
```bash
/nix/store/xpinf75gxhl8aglw2z7631k89iiml7rz-keepassxc-2.7.10      38.1 MiB       884.4 MiB # current master
/nix/store/ybqfbc07i4w7cs5n1m9x33racy2zksd7-keepassxc-2.7.10      38.0 MiB       560.3 MiB # KIO removed
```
