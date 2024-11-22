From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking: Update fqdnOrHostName logic to handle empty hostName
Date: Fri, 22 Nov 2024 09:52:15 +0000
Message-ID: <357647.c2493358960@nixpkgs.nixlore.dev>
In-Reply-To: <357647@nixpkgs.nixlore.dev>
References: <357647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357647#issuecomment-2493358960
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think @roberth ? maybe its prefered simply remove this line from `os-release`: https://github.com/jopejoe1/nixpkgs/blob/3dec4d4a9e42564a2f952c2899a1a81249587f6a/nixos/modules/misc/version.nix#L44
