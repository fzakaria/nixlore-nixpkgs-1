From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.{fetchCargoVendor,importCargoLock}: support lockfile v4 escaping
Date: Tue, 07 Jan 2025 20:00:20 +0000
Message-ID: <371795.c2576120540@nixpkgs.nixlore.dev>
In-Reply-To: <371795@nixpkgs.nixlore.dev>
References: <371795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371795#issuecomment-2576120540
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jsoo1
at this point this PR does not fix `importCargoLock` (`cargoLock = { ... }`),
only `fetchCargoVendor` (`useFetchCargoVendor = true; cargoHash = "...";`).
I'll be pushing a fix for `importCargoLock` soon
