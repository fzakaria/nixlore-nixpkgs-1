From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] linuxPackages.systemtap: fix cross-build by depending on host Python
Date: Sun, 26 Nov 2023 16:30:09 +0000
Message-ID: <270181.c1826828777@nixpkgs.nixlore.dev>
In-Reply-To: <270181@nixpkgs.nixlore.dev>
References: <270181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270181#issuecomment-1826828777
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully on ofborg Linux, I don't think it's worth waiting for Darwin to finally realize meta.platforms doesn't include it :-)
