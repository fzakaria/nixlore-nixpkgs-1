From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: fix build; switch from qt5 to qt6
Date: Tue, 28 Nov 2023 11:42:37 +0000
Message-ID: <268874.c1829661572@nixpkgs.nixlore.dev>
In-Reply-To: <268874@nixpkgs.nixlore.dev>
References: <268874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268874#issuecomment-1829661572
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin needs https://github.com/rizinorg/cutter/issues/3188#issuecomment-1829657417 to work, just importing the other patch is not enough

I'm inclined to merge this anyway since I mean the build is broken now as-is and whenever upstream fixes it, we can pull it in and backport it too
