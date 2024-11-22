From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: fix cursor issues
Date: Fri, 22 Nov 2024 07:38:33 +0000
Message-ID: <358010.c2493069189@nixpkgs.nixlore.dev>
In-Reply-To: <358010@nixpkgs.nixlore.dev>
References: <358010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358010#issuecomment-2493069189
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For testing, please simply point your Nixpkgs at this branch. If you use NIX_PATH then use `-I nixpkgs=https://github.com/Steinhagen/nixpkgs/archive/refs/heads/heroic-xorg-mouse-fix.zip` and flakes users can use the flake url `github:Steinhagen/nixpkgs/heroic-xorg-mouse-fix`.
