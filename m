From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `'targetPlatforms' missing` when `nixos-rebuild` with `nixpkgs` >= `nixos-unstable` in flake
Date: Tue, 15 Oct 2024 19:12:28 +0000
Message-ID: <348832.c2414810938@nixpkgs.nixlore.dev>
In-Reply-To: <348832@nixpkgs.nixlore.dev>
References: <348832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348832#issuecomment-2414810938
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that mean you're using the cosmic overlay, which uses some non-Nixpkgs rustc?

that suggestion helps in my case, as now i can rebuild by disabling this overlay:
https://github.com/oppiliappan/statix/blob/d324490e45bcda1b664f28b6f88da8580deda76b/flake.nix#L39
