From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: deprecate networking.extraHosts
Date: Wed, 04 Jun 2025 15:09:21 +0000
Message-ID: <413925.c2940406270@nixpkgs.nixlore.dev>
In-Reply-To: <413925@nixpkgs.nixlore.dev>
References: <413925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413925#issuecomment-2940406270
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd recommend adding an evaluation warning if the option is set, unless too many modules configure it in-tree.

This was my first reaction, as well.. I don't know how a user would migrate away from it until they receive notice. But, if the idea is to just add a description notice for in tree development while we wait for in tree migration, that is fine. However, a warning would also drive migration quicker :P
