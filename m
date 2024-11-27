From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `virt-manager` cannot save preference since nixpkgs-23.11-darwin on macOS
Date: Wed, 27 Nov 2024 19:00:05 +0000
Message-ID: <294640.c2504597280@nixpkgs.nixlore.dev>
In-Reply-To: <294640@nixpkgs.nixlore.dev>
References: <294640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294640#issuecomment-2504597280
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program could be wrapped with `GSETTINGS_BACKEND=keyfile` on darwin
