From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.rlax: fix build
Date: Tue, 09 Jan 2024 12:38:37 +0000
Message-ID: <275438.c1882997971@nixpkgs.nixlore.dev>
In-Reply-To: <275438@nixpkgs.nixlore.dev>
References: <275438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275438#issuecomment-1882997971
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can try to interactively run the build using [nix-develop-interactive.bash](https://github.com/imincik/nix-utils/blob/master/nix-develop-interactive.bash).

Thanks ! I wonder how I was not already aware of this tool.
So I was able to check.
The images are indeed different...by a minuscule amount. If you quickly cycle between expected and actual images, you see that a few elements are 1 pixel shifted.
Now, to know why this is happening... well I have no idea. Maybe some dependency being too old...
