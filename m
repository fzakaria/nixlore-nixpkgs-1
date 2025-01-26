From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ja2-stracciatella: refactor
Date: Sun, 26 Jan 2025 23:36:54 +0000
Message-ID: <353027.c2614635406@nixpkgs.nixlore.dev>
In-Reply-To: <353027@nixpkgs.nixlore.dev>
References: <353027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353027#issuecomment-2614635406
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.17.0 version was still using the old v1 checksum format, so I had to also update the package.

The `installCheckPhase` has some error messages, but the tests do pass... don't know if that's intended.
