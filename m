From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium-next-{desktop,server}: init at 0.90.12
Date: Thu, 05 Dec 2024 14:33:59 +0000
Message-ID: <356930.c2520491670@nixpkgs.nixlore.dev>
In-Reply-To: <356930@nixpkgs.nixlore.dev>
References: <356930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356930#issuecomment-2520491670
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The desktop app is a little more involved, but this would let us use the nix-patched electron.

Unfortunately the desktop app uses electron-forge, which is used by no other packages in nixpkgs. I tried to build from source a while ago, and it wasn't really possible..
