From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cura
Date: Wed, 10 Jul 2024 08:11:13 +0000
Message-ID: <325896.c2219838657@nixpkgs.nixlore.dev>
In-Reply-To: <325896@nixpkgs.nixlore.dev>
References: <325896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325896#issuecomment-2219838657
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some related discussion is in https://github.com/NixOS/nixpkgs/issues/186570
Sip4 has explicitly disabled python 3.12, as it needs distutils which were removed in that version: https://github.com/NixOS/nixpkgs/commit/544c197eb80505155ceea67aac87af9f217f7310

Both cura and sip4 are really old currently.
