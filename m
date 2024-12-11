From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts - complains about issue with steamwebhelper
Date: Wed, 11 Dec 2024 01:53:47 +0000
Message-ID: <362525.c2533442151@nixpkgs.nixlore.dev>
In-Reply-To: <362525@nixpkgs.nixlore.dev>
References: <362525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362525#issuecomment-2533442151
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had been installing steam with `nix-env`, which worked on NixOS 24.05 but not 24.11, and got this issue.

Switching to `programs.steam.enable` at a NixOS level fixed it for me.
