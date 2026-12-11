From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add withUpki option
Date: Fri, 11 Dec 2026 16:21:31 +0000
Message-ID: <578400.c7627017448@nixpkgs.nixlore.dev>
In-Reply-To: <578400@nixpkgs.nixlore.dev>
References: <578400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578400#issuecomment-7627017448
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I don't know how to solve that, since we likely want to make sure `pkgs.cargo` links to a version of `pkgs.openssl` with `upki` support. Unless we build `upki` with the bootstrap cargo(?) I don't know how to break that loop.
