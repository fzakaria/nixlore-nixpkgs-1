From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: new Nvidia beta driver 550.40.07
Date: Wed, 31 Jan 2024 09:41:25 +0000
Message-ID: <285112.c1918737524@nixpkgs.nixlore.dev>
In-Reply-To: <285112@nixpkgs.nixlore.dev>
References: <285112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285112#issuecomment-1918737524
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you updated your flake inputs within this week? The commit bumping the driver version to 550 (which you can see [here](https://github.com/NixOS/nixpkgs/commit/0f71ad2021d8d8daa1c99256213051138488d6ff)) only occurred a week ago. If not, run ```nix flake lock --update-input nixpkgs``` in your flake directory.
