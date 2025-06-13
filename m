From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst: init at 2.0.0
Date: Fri, 13 Jun 2025 12:54:49 +0000
Message-ID: <415201.c2970303826@nixpkgs.nixlore.dev>
In-Reply-To: <415201@nixpkgs.nixlore.dev>
References: <415201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415201#issuecomment-2970303826
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tested on aarch64-darwin again? When `ctest` is run, `$out/lib` isn't prepared yet, so 9 tests will fail.
