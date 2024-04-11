From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.python-lsp-black: fix tests for black 24.3.0+
Date: Thu, 11 Apr 2024 18:58:03 +0000
Message-ID: <303044.c2050324546@nixpkgs.nixlore.dev>
In-Reply-To: <303044@nixpkgs.nixlore.dev>
References: <303044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303044#issuecomment-2050324546
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll also drop the ` (versionOlder version "2.0.1") && (...)` to make the patches fail explicitly instead of being silently ignored
