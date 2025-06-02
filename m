From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.rucio: init at 32.8.6
Date: Mon, 02 Jun 2025 14:32:19 +0000
Message-ID: <410379.c2931015679@nixpkgs.nixlore.dev>
In-Reply-To: <410379@nixpkgs.nixlore.dev>
References: <410379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410379#issuecomment-2931015679
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the dependency chain is: rucio -> oic -> pyjwkest -> future.

Future is not going to be supported for 3.13. pyjwkest is archived since December 2024. oic has a long-standing issue to replace pyjwkest: https://github.com/CZ-NIC/pyoidc/issues/649.

So I don't think a short-term solution is near.
