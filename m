From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kresd: incorrect address specification when listening to an interface
Date: Fri, 10 Nov 2023 09:59:38 +0000
Message-ID: <266629.c1805429686@nixpkgs.nixlore.dev>
In-Reply-To: <266629@nixpkgs.nixlore.dev>
References: <266629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266629#issuecomment-1805429686
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, this would probably be fixed just in documentation.  Unless it's a really trivial fix. systemd sockets aren't used here for years, and the whole config will be soon deprecating attribute and all kresd config will be nix-written isomorphic to a json basically.
