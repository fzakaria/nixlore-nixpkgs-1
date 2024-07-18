From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lspce: 1.0.0-unstable-2024-02-03 -> 1.1.0-unstable-2024-07-13
Date: Thu, 18 Jul 2024 01:43:37 +0000
Message-ID: <326981.c2235065771@nixpkgs.nixlore.dev>
In-Reply-To: <326981@nixpkgs.nixlore.dev>
References: <326981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326981#issuecomment-2235065771
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the delay, I was dealing with some [orphans](https://github.com/NixOS/nixpkgs/issues/327779) and [corpses](https://github.com/NixOS/nixpkgs/issues/290642).

I took a middle approach:

- The lspce-module has its own file;
- The elisp code calls this module.
