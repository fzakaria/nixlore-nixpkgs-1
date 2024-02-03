From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages: add common patch for new kernel releases
Date: Sat, 03 Feb 2024 12:42:12 +0000
Message-ID: <286058.c1925311122@nixpkgs.nixlore.dev>
In-Reply-To: <286058@nixpkgs.nixlore.dev>
References: <286058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286058#issuecomment-1925311122
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks the backport will need to race after #285575 to avoid breaking the nvidia drivers on stable for too long.
