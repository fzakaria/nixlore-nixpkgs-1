From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/tests: Fix eval for Nix >= 2.28
Date: Thu, 10 Apr 2025 17:39:38 +0000
Message-ID: <397730.c2794661331@nixpkgs.nixlore.dev>
In-Reply-To: <397730@nixpkgs.nixlore.dev>
References: <397730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397730#issuecomment-2794661331
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we move this package out of lib/tests? It's very easy to miss when touching nix packaging. I know about it but I also may forget about it again. Alternative is to link it in passthru tests of nix.
