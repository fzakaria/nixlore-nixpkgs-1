From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelfUnstable: 0.18.0-unstable-2024-11-18 -> 0.18.0-unstable-2025-01-07
Date: Tue, 07 Jan 2025 14:48:45 +0000
Message-ID: <371776.r2534531409@nixpkgs.nixlore.dev>
In-Reply-To: <371776@nixpkgs.nixlore.dev>
References: <371776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371776#pullrequestreview-2534531409
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've checked `thunderbird-bin` (which uses `patchelfUnstable`) and it seems to work.

It will also fix https://github.com/NixOS/nixpkgs/issues/226339, once we adjust pCloud to use `patchelfUnstable` as well (which I plan to do after this pull request is merged).

Reviewed-by: Patryk27 <Patryk27@users.noreply.github.com>
