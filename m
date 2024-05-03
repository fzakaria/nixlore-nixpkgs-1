From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickwit: Include and reference default config file
Date: Fri, 03 May 2024 07:03:34 +0000
Message-ID: <289000.c2092426798@nixpkgs.nixlore.dev>
In-Reply-To: <289000@nixpkgs.nixlore.dev>
References: <289000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289000#issuecomment-2092426798
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @nh2,
I've begun to work on the nixos module for quickwit myself and hit the same issue with the UI (https://github.com/NixOS/nixpkgs/pull/307808). 
From what I saw in their Dockerfile the UI is built from node then copied to quickwit sources. 
But I'm not sure Nix can build node apps.
