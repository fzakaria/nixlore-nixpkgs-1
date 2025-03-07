From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add darwin support and do minor refactor
Date: Fri, 07 Mar 2025 23:27:19 +0000
Message-ID: <369559.c2707699018@nixpkgs.nixlore.dev>
In-Reply-To: <369559@nixpkgs.nixlore.dev>
References: <369559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369559#issuecomment-2707699018
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added libobjc as a lib, hopefully that fixes the tests.
(I don't have an aarch64 darwin VM set up, I can't test it)
