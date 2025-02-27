From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.{importCargoLock, fetchCargoVendor}: remove broken symlinks before copying tree
Date: Thu, 27 Feb 2025 21:03:40 +0000
Message-ID: <379049.c2689107142@nixpkgs.nixlore.dev>
In-Reply-To: <379049@nixpkgs.nixlore.dev>
References: <379049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379049#issuecomment-2689107142
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this diff looks pretty understandable.

Merging this will cause a rebuild of all rust packages though, so it will have to target staging.
