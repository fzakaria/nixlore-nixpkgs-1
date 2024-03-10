From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Support systemd initrd
Date: Sun, 10 Mar 2024 23:24:47 +0000
Message-ID: <291750.c1987408197@nixpkgs.nixlore.dev>
In-Reply-To: <291750@nixpkgs.nixlore.dev>
References: <291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291750#issuecomment-1987408197
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the overlay thing doesn't create the same depends values. Though, see https://github.com/NixOS/nixpkgs/pull/233707 or https://github.com/NixOS/nixpkgs/pull/273642

Afaik the depends are just a no-op right now even in the scripted initrd.
