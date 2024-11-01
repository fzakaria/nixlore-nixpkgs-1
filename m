From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use containers for NixOS tests?
Date: Fri, 01 Nov 2024 12:32:34 +0000
Message-ID: <350899.c2451800471@nixpkgs.nixlore.dev>
In-Reply-To: <350899@nixpkgs.nixlore.dev>
References: <350899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350899#issuecomment-2451800471
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't even need to import any rootfs as we can simply bind-mount the `/nix/store/` into the container.

I think the hard part here would be to start our systemd in the container and point it at our NixOS stage-{1,2}.
