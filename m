From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.sigstore: 2.1.5 -> 3.5.1; python3Packages.securesystemslib: 0.31.0 -> 1.1.0; python3Packages.tuf: 3.1.1 -> 5.1.0
Date: Wed, 13 Nov 2024 19:09:52 +0000
Message-ID: <355640.c2474501653@nixpkgs.nixlore.dev>
In-Reply-To: <355640@nixpkgs.nixlore.dev>
References: <355640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355640#issuecomment-2474501653
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires an update of `aiogithubapi` (as mentioned at https://github.com/NixOS/nixpkgs/pull/304626#issuecomment-2186236509) to not break the Home Assistant integration.
