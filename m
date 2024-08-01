From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.2p26 -> 5.2p32; add upstream fix for `pop_var_context` error
Date: Thu, 01 Aug 2024 15:18:51 +0000
Message-ID: <331540.c2263336538@nixpkgs.nixlore.dev>
In-Reply-To: <331540@nixpkgs.nixlore.dev>
References: <331540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331540#issuecomment-2263336538
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this on an intentionally broken package, and the error is in fact gone (and everything else works normally). Going to try building up to something more interesting now, like Mesa.
