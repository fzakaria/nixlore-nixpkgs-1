From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing libsoup 2.4
Date: Sat, 12 Apr 2025 10:02:42 +0000
Message-ID: <360897.c2798767904@nixpkgs.nixlore.dev>
In-Reply-To: <360897@nixpkgs.nixlore.dev>
References: <360897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360897#issuecomment-2798767904
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/f675531bc7e6657c10a18b565cfebd8aa9e24c14/pkgs/by-name/en/en-croissant/package.nix#L53-L61
`en-croissant` is an absolute mess :/
However, once https://github.com/franciscoBSalgueiro/en-croissant/pull/407 hits release it can be updated trivially. An `-unstable` *might* make sense too, not sure.
