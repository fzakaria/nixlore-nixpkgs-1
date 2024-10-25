From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-550.78
Date: Fri, 25 Oct 2024 22:53:13 +0000
Message-ID: <341844.c2438998066@nixpkgs.nixlore.dev>
In-Reply-To: <341844@nixpkgs.nixlore.dev>
References: <341844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341844#issuecomment-2438998066
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, it builds with `boot.kernelPackages = pkgs.linuxPackages_6_6;`, but not with `_6_11`.
