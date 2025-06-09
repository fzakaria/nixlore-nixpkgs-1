From: "scribblemaniac" <scribblemaniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pencil2d: ffmpeg dependency missing
Date: Mon, 09 Jun 2025 11:35:39 +0000
Message-ID: <411051.c2955532491@nixpkgs.nixlore.dev>
In-Reply-To: <411051@nixpkgs.nixlore.dev>
References: <411051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411051#issuecomment-2955532491
X-GitHub-Login: scribblemaniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing with the Graphical ISO live image. Just boot it up and install pencil2d with nix-env. It will work for me, but only if I manually install nixos.ffmpeg_6 in addition to nixos.pencil2d.
