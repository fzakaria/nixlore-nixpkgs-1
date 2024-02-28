From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: woeusbgui fails to start (package "woeusb-ng")
Date: Wed, 28 Feb 2024 18:24:30 +0000
Message-ID: <291932.c1969583421@nixpkgs.nixlore.dev>
In-Reply-To: <291932@nixpkgs.nixlore.dev>
References: <291932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291932#issuecomment-1969583421
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please run 
```
nix-shell -p nix-info --run "nix-info -m"
```
