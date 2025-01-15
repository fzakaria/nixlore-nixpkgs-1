From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: Support remote databases
Date: Wed, 15 Jan 2025 12:19:40 +0000
Message-ID: <368137.c2592651024@nixpkgs.nixlore.dev>
In-Reply-To: <368137@nixpkgs.nixlore.dev>
References: <368137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368137#issuecomment-2592651024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This only adds hardening when ran locally rather than loosen it when not local.

If the option is not sec, aka no private networking, then it is open to connect via TCP to other things.

> why does it need private networking? Local DB connections are made using unix sockets, not networking, right?

yeah and none local DBs are done via networking.
