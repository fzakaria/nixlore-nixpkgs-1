From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot-builder.py can take minutes to run when /nix/store contains many elements
Date: Thu, 01 Feb 2024 22:51:49 +0000
Message-ID: <283795.c1922430616@nixpkgs.nixlore.dev>
In-Reply-To: <283795@nixpkgs.nixlore.dev>
References: <283795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283795#issuecomment-1922430616
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe needs to be spinned off into a separate issue, but I think there are more Python scripts affected by this, such as `auto-patchelf.py` or `catch-conflict.py`.

Quick search:
`find /nix/store -maxdepth 1 -type f -name "*.py"`
