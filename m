From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd-fonts: Corrupted font files
Date: Mon, 09 Dec 2024 19:01:02 +0000
Message-ID: <363677.c2529117430@nixpkgs.nixlore.dev>
In-Reply-To: <363677@nixpkgs.nixlore.dev>
References: <363677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363677#issuecomment-2529117430
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also just ran into this. :laughing: 

Can you try running `fc-cache -rf`. For me this fixed it after restarting the affected application.

ref: https://github.com/NixOS/nixpkgs/issues/57780#issuecomment-2510229734
