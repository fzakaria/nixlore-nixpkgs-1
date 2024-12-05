From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium-next-{desktop,server}: init at 0.90.12
Date: Thu, 05 Dec 2024 14:30:24 +0000
Message-ID: <356930.c2520482629@nixpkgs.nixlore.dev>
In-Reply-To: <356930@nixpkgs.nixlore.dev>
References: <356930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356930#issuecomment-2520482629
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to build the packages instead of fetching them from GitHub releases?

For the server, the build script [is a little messy](https://github.com/TriliumNext/Notes/blob/4e2cd4ac35cfc9489ae2320d7019818579bce829/bin/build-server.sh) but I think most of this can be skipped. The desktop app is a little more involved, but this would let us use the nix-patched electron.
