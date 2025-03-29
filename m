From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookstack: 24.12.1 -> 25.05.1, nixos/bookstack: refactor, nixosTests.bookstack: init
Date: Sat, 29 Mar 2025 16:56:03 +0000
Message-ID: <389071.c2763735405@nixpkgs.nixlore.dev>
In-Reply-To: <389071@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071#issuecomment-2763735405
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@savyajha could you pin php version to 8.3 here as we prepare bumping a default version to 8.4 in https://github.com/NixOS/nixpkgs/pull/394112

Based on https://github.com/BookStackApp/BookStack/issues/5358 bookstack has some issues with php 8.4
