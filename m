From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpgtk: 6.5.9 -> 6.6.1
Date: Mon, 28 Oct 2024 08:59:06 +0000
Message-ID: <351070.c2440923278@nixpkgs.nixlore.dev>
In-Reply-To: <351070@nixpkgs.nixlore.dev>
References: <351070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351070#issuecomment-2440923278
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you move the package to `pkgs/by-name/wp/wpgtk` and remove it from `all-packages`?
After that we can use the mergebot to automatically merge updates. 😇 

Apart from that you can IMO remove the `Draft` statement, or do you want to do something more? It seems to work for me
