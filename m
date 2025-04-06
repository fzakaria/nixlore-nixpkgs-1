From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tetrd: program missing
Date: Sun, 06 Apr 2025 03:14:39 +0000
Message-ID: <394361.c2781195313@nixpkgs.nixlore.dev>
In-Reply-To: <394361@nixpkgs.nixlore.dev>
References: <394361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394361#issuecomment-2781195313
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The web archive link is broken at the moment too.
I suggest uploading the [Tetrd linux .pkg variant](https://download.tetrd.app/files/tetrd.linux_amd64.pkg.tar.xz) from [here](https://tetrd.app/server) to the [Internet Archive](https://archive.org/) or another permanent source and updating the derivation. (Check the file structure of the downloaded file! It might have changed which is why you don't see tetrd!)
Unfortunately I have no time to maintain anything nix at the moment.

>Also, search.nixos.org even states it provides no programs

[Tetrd service module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/tetrd.nix)
[Tetrd package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/te/tetrd/package.nix)
![https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=tetrd](https://github.com/user-attachments/assets/ea4ca941-f0df-43d8-a383-44d3caf00b1e)
???
