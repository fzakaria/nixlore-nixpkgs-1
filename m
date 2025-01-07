From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: lockFile does not escape git branches as expected
Date: Tue, 07 Jan 2025 13:10:55 +0000
Message-ID: <371692.c2575263849@nixpkgs.nixlore.dev>
In-Reply-To: <371692@nixpkgs.nixlore.dev>
References: <371692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371692#issuecomment-2575263849
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened a fix for fetchCargoVendor

I do not really want to do the importCargoLock fix, but should be as straightforward as using some kind of bash utility to decode gitParts.value (conditionally)
