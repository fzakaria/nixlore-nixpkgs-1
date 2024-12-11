From: "Readf0x" <Readf0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kvantum theming broken on qt5
Date: Wed, 11 Dec 2024 21:28:24 +0000
Message-ID: <355277.c2537230315@nixpkgs.nixlore.dev>
In-Reply-To: <355277@nixpkgs.nixlore.dev>
References: <355277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355277#issuecomment-2537230315
X-GitHub-Login: Readf0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary fix, deploy your theme to one of the working kvantum theme paths. For me that looked like:
```nix
home.file.".config/Kvantum/Colloid".source = "${pkgs.colloid-kde}/share/Kvantum/Colloid";
```
