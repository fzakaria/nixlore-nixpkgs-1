From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "openjpeg: 2.5.2 -> 2.5.3"
Date: Thu, 02 Jan 2025 01:29:28 +0000
Message-ID: <370072.c2567213561@nixpkgs.nixlore.dev>
In-Reply-To: <370072@nixpkgs.nixlore.dev>
References: <370072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370072#issuecomment-2567213561
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests were not really running until I fixed / enabled them in da65c302a18a59c48111bdf219de09cd4b314ce9 and disabled the ones that failed and then disabled more in 8dc067b88f1010a012a7fca01d54307fe5831ca9

the tests could be flaky there could be underlying issues, the test database could need to get updated.
