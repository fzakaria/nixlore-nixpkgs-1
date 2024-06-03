From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ArmCord: fails to launch under Wayland
Date: Mon, 03 Jun 2024 16:27:26 +0000
Message-ID: <316944.c2145643691@nixpkgs.nixlore.dev>
In-Reply-To: <316944@nixpkgs.nixlore.dev>
References: <316944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316944#issuecomment-2145643691
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably need makeShellWrapper instead of makeBinaryWrapper in the package
