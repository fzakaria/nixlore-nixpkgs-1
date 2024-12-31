From: "curtbushko" <curtbushko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Tue, 31 Dec 2024 04:48:52 +0000
Message-ID: <342082.c2566129720@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2566129720
X-GitHub-Login: curtbushko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @curtbushko what did you change?

@poperigby I had installed nixos initially which setup the correct hardware-configuration.nix for the machine, switched over to a shared configuration that had an incorrect hardware-configuration.nix from another machine.

See diff: https://github.com/curtbushko/nixos-config/commit/4149d3f3835808b759192512abaf0bf919386911
