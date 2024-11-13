From: "m1dugh" <m1dugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 21:03:00 +0000
Message-ID: <350777.c2474780104@nixpkgs.nixlore.dev>
In-Reply-To: <350777@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#issuecomment-2474780104
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out there is a bug running the gui with `webkitgtk` version `2.46.3+abi=4.0` which causes the application to crash. This is caused by `webkitgtk` lib only. To fix it, one needs to override the `webkitgtk` version to `2.44.3+abi=4.0` which is the current version in `nixos-24.05` :disappointed: .
