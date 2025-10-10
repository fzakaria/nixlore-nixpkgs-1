From: "benbot" <benbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_trenchbroom_2025.2_=E2=86=92_2025.3?=
Date: Fri, 10 Oct 2025 12:56:38 +0000
Message-ID: <418877.c3389943195@nixpkgs.nixlore.dev>
In-Reply-To: <418877@nixpkgs.nixlore.dev>
References: <418877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418877#issuecomment-3389943195
X-GitHub-Login: benbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Jayman2000 you can permit insecure packages in order to install trenchbroom yourself, but it seems like they very recently disabled libjpeg_turbo, so there's now 2 issues with using trenchbroom in nix.

I opt for the flatpak version nowadays :\

https://github.com/NixOS/nixpkgs/commit/608422bd4ba434d02278602bc74c46d10bfde2ba
