From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: move trusted-user to config
Date: Tue, 06 Aug 2024 09:39:54 +0000
Message-ID: <318635.c2270844350@nixpkgs.nixlore.dev>
In-Reply-To: <318635@nixpkgs.nixlore.dev>
References: <318635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318635#issuecomment-2270844350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could there be a reason to not want to have root in this list? How would one do that?

You can always empty it with `lib.mkForce [ ]`
