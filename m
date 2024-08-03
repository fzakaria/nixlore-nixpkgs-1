From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: use given package for dockerCompat
Date: Sat, 03 Aug 2024 17:21:37 +0000
Message-ID: <267321.c2267076978@nixpkgs.nixlore.dev>
In-Reply-To: <267321@nixpkgs.nixlore.dev>
References: <267321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267321#issuecomment-2267076978
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I see the issue: `podman.package` *is* the final package.
