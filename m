From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/filesystems: fix special file-systems for systemd-nspawn
Date: Wed, 02 Oct 2024 22:22:20 +0000
Message-ID: <345899.c2389789526@nixpkgs.nixlore.dev>
In-Reply-To: <345899@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899#issuecomment-2389789526
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will be the only place I'll special-case for nspawn for now.

the situation may not be so dire... in many cases we can deal directly with `systemd` units which have a convenient condition directive to check for `nspawn`... so this may be one of the only places we would actually need to use an option like this
