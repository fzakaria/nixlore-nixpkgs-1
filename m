From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: migrate to by-name
Date: Sat, 23 Nov 2024 15:50:49 +0000
Message-ID: <358295.c2495520235@nixpkgs.nixlore.dev>
In-Reply-To: <358295@nixpkgs.nixlore.dev>
References: <358295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358295#issuecomment-2495520235
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so my link was for different software versions but maybe it applies here too. Why do we need to keep both qt5 and qt6 variants anyway ? 
would it be simpler to do this from all-packages.nix ? 
```all-packages.nix
zeal = callPackage ../byname/zeal { qt = qt6 }
zeal-qt5 = zeal.override {qt=qt5}` 
```
