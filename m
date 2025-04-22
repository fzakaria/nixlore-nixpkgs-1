From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-manual: anchor links reference the wrong file
Date: Tue, 22 Apr 2025 09:54:29 +0000
Message-ID: <400785.c2820799062@nixpkgs.nixlore.dev>
In-Reply-To: <400785@nixpkgs.nixlore.dev>
References: <400785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400785#issuecomment-2820799062
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have two solutions here (not sure which one is the least breaking one):

1. Remove the `mv` command renaming `index.html` to `manual.html`
2. Substitute all references to `index.html` from the source file
