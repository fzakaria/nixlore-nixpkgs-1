From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Thu, 11 Jan 2024 00:08:08 +0000
Message-ID: <273062.c1885959452@nixpkgs.nixlore.dev>
In-Reply-To: <273062@nixpkgs.nixlore.dev>
References: <273062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273062#issuecomment-1885959452
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know what the problem is, there is an assertion that there is a "sort-key" line in entries, which doesn't exist for entries generated with older versions of the builder.
