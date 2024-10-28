From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_Jellyfin_10.9.11_=E2=86=92_10.10.0?=
Date: Mon, 28 Oct 2024 13:18:47 +0000
Message-ID: <351607.c2441567926@nixpkgs.nixlore.dev>
In-Reply-To: <351607@nixpkgs.nixlore.dev>
References: <351607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351607#issuecomment-2441567926
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done this locally (not the jellyfin-ffmpeg thing yet), it's pretty straightforward, the only thing to keep in mind is it has a new optional dependency that grabs native binaries for dart sass, which won't work for nix, but you only have remove the sass-embedded* stuff in node_modules in preBuild for jellyfin-web to fix that
