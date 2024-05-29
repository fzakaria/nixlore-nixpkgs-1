From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repart-image: remove --map-root-user flag from unshare
Date: Wed, 29 May 2024 14:19:16 +0000
Message-ID: <314890.c2137535607@nixpkgs.nixlore.dev>
In-Reply-To: <314890@nixpkgs.nixlore.dev>
References: <314890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314890#issuecomment-2137535607
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't use dashes in `system.image.version`. Test is passing now

This is actually a bug in `nixos/version`... I'm working on a fix.

Edit: https://github.com/NixOS/nixpkgs/pull/315656
