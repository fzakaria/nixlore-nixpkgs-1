From: "silverjam" <silverjam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `man install` reports corrupt index cache
Date: Mon, 08 Jun 2026 19:06:12 +0000
Message-ID: <287316.c4652475295@nixpkgs.nixlore.dev>
In-Reply-To: <287316@nixpkgs.nixlore.dev>
References: <287316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287316#issuecomment-4652475295
X-GitHub-Login: silverjam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing this on home-manager, I don't have npm, but I do have `nodejs` and `nodejs.pkgs.pnpm` -- both `man 1 install` and `man 5 install` work for me but `man install` issues the corrupt index error.
