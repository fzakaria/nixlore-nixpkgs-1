From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: Support remote databases
Date: Tue, 14 Jan 2025 17:19:53 +0000
Message-ID: <368137.c2590620991@nixpkgs.nixlore.dev>
In-Reply-To: <368137@nixpkgs.nixlore.dev>
References: <368137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368137#issuecomment-2590620991
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I missing something or does the code not reflect the intention? This only adds hardening when ran locally rather than loosen it when not local.

This also doesn't really make much sense to me; why does it need private networking? Local DB connections are made using unix sockets, not networking, right?
