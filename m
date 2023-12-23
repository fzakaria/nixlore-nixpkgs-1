From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyxel: init at 2.0.7
Date: Sat, 23 Dec 2023 18:29:11 +0000
Message-ID: <276354.c1868347260@nixpkgs.nixlore.dev>
In-Reply-To: <276354@nixpkgs.nixlore.dev>
References: <276354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276354#issuecomment-1868347260
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to move package from `pkgs/by-name` because derivations here are not allowed to have path literals pointing to outside of the directory.
