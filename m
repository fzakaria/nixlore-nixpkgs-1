From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icingaweb2: include schema dir in $out/
Date: Mon, 10 Feb 2025 14:50:26 +0000
Message-ID: <380065.c2648235610@nixpkgs.nixlore.dev>
In-Reply-To: <380065@nixpkgs.nixlore.dev>
References: <380065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380065#issuecomment-2648235610
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone mind if I put schema/ directly below $out/ instead? Just discovered that Icinga Web's DB migration hook expects schema/ directly in /nix/store/\*-icingaweb2-\*/
