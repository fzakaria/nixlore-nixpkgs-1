From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: use systemd credentials for privateKeyFile and presharedKeyFile
Date: Fri, 27 Dec 2024 02:18:54 +0000
Message-ID: <364078.c2563242458@nixpkgs.nixlore.dev>
In-Reply-To: <364078@nixpkgs.nixlore.dev>
References: <364078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364078#issuecomment-2563242458
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So question: Is this meant to work out of the box, or are there additional steps, and are those steps documented somewhere?

That should just work out of the box. There is probably a bug here. I'm working on some other things right now, but this could probably use a NixOS test using `presharedKeyFile`.

Stab in the dark, but: What happens if you set the `name` of the peer manually to something simple (instead of letting it use the public key automatically)?
