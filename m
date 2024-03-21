From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pretix: Fix pdf generation
Date: Thu, 21 Mar 2024 15:10:10 +0000
Message-ID: <297737.c2012564177@nixpkgs.nixlore.dev>
In-Reply-To: <297737@nixpkgs.nixlore.dev>
References: <297737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297737#issuecomment-2012564177
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Apparently I tested PDF generation before hardening, silly me.

Instead of removing the definition, please set it to false and add a comment, that the lovely pdftk java vm requires it.
