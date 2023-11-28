From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix bcachefs filesystem with symlinks
Date: Tue, 28 Nov 2023 09:19:47 +0000
Message-ID: <268127.c1829408111@nixpkgs.nixlore.dev>
In-Reply-To: <268127@nixpkgs.nixlore.dev>
References: <268127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268127#issuecomment-1829408111
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 Did a fix like this also need to be applied to systemd initrd?

systemd initrd works with single device mounts, without any change like this required.
