From: "felifluid" <felifluid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: sometimes "OSError: [Errno 5] Input/output error" on `nixos-rebuild switch/boot` / `swtich-to-configuration`
Date: Mon, 07 Jul 2025 16:30:00 +0000
Message-ID: <418157.c3045841620@nixpkgs.nixlore.dev>
In-Reply-To: <418157@nixpkgs.nixlore.dev>
References: <418157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418157#issuecomment-3045841620
X-GitHub-Login: felifluid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facing the same issue. Just started when modifying my nixos config. But even rolling it back doesn't seem to fix it. `dmesg` also shows the same errors and my `/boot` isn't out of space either.
