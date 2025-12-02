From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.financial: 0.5.3 -> 0.5.4
Date: Tue, 02 Dec 2025 10:55:51 +0000
Message-ID: <420159.c3601428461@nixpkgs.nixlore.dev>
In-Reply-To: <420159@nixpkgs.nixlore.dev>
References: <420159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420159#issuecomment-3601428461
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error messages you posted make me believe this depends on the `statistics` package - so I added that as a dependency. This fixes the tests for me.
