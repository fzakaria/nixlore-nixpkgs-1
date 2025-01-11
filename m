From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add darwin support and do minor refactor
Date: Sat, 11 Jan 2025 19:27:06 +0000
Message-ID: <369559.c2585383421@nixpkgs.nixlore.dev>
In-Reply-To: <369559@nixpkgs.nixlore.dev>
References: <369559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369559#issuecomment-2585383421
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a patch which makes the app just open the releases page when an update is available.
This is done by forcing a `canUpdate` to false.

If it's better, I can make it just do nothing.
