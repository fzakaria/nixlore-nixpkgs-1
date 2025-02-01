From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustPlatform.fetchCargoTarball: deprecate
Date: Sat, 01 Feb 2025 08:29:13 +0000
Message-ID: <378288.c2628853147@nixpkgs.nixlore.dev>
In-Reply-To: <378288@nixpkgs.nixlore.dev>
References: <378288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378288#issuecomment-2628853147
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since people don't often use fetchCargoTarball by itself, maybe buildRustPackage's boolean flag should be mentioned in the warning.

Or maybe just add another warning into buildRustPackage when the boolean flag is set to false.
