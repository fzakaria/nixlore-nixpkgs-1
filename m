From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: make default value for codegenUnits configurable
Date: Mon, 24 Feb 2025 09:16:00 +0000
Message-ID: <383716.c2677818260@nixpkgs.nixlore.dev>
In-Reply-To: <383716@nixpkgs.nixlore.dev>
References: <383716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383716#issuecomment-2677818260
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, fwiw, in our own monorepo, increasing codegen units to 16 decreased our cold build time from 9 to 7 minutes.
