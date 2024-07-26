From: "ahuston-0" <ahuston-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add useFUSEOverlayFS
Date: Fri, 26 Jul 2024 21:43:37 +0000
Message-ID: <329696.c2253548354@nixpkgs.nixlore.dev>
In-Reply-To: <329696@nixpkgs.nixlore.dev>
References: <329696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329696#issuecomment-2253548354
X-GitHub-Login: ahuston-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! Person who raised the issue originally here. I am now able to get into the runAsRoot script using this new setting, whereas previously it was crashing when trying to mount the final overlayfs layer.
