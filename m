From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dream-html: init at 3.10.1
Date: Tue, 17 Jun 2025 12:27:50 +0000
Message-ID: <415700.c2980181927@nixpkgs.nixlore.dev>
In-Reply-To: <415700@nixpkgs.nixlore.dev>
References: <415700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415700#issuecomment-2980181927
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That uses `pure-html` which looks OK. However, `dream-html` fails to build (missing `ppxlib` build input). I’ll open a PR with a fix later today.
