From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package readd request: Logseq
Date: Wed, 12 Mar 2025 11:15:01 +0000
Message-ID: <389011.c2717518407@nixpkgs.nixlore.dev>
In-Reply-To: <389011@nixpkgs.nixlore.dev>
References: <389011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389011#issuecomment-2717518407
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just use an older revision of nixpkgs until then (only for this package).

Also, I took a look at what it would take to package it from source, and it is very convoluted.
I think I'll be able to manage it, but I don't wish anyone else the pain of figuring it out. (multi yarn.lock project + native stuff + electron + other crazy stuff)
