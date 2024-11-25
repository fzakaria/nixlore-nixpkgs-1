From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv.mkDerivation: support output checks with and without structuredAttrs
Date: Mon, 25 Nov 2024 17:51:20 +0000
Message-ID: <357054.c2498672774@nixpkgs.nixlore.dev>
In-Reply-To: <357054@nixpkgs.nixlore.dev>
References: <357054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357054#issuecomment-2498672774
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re rebuilds: IIUC, those are caused by adding empty `outputChecks.<each-output> = {}` to all derivations which already use structuredAttrs. This could be prevented, but only at the cost of readability of the code, I think. Those empty outputChecks should not do any harm.
