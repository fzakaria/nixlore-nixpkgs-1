From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: fix build with clang 16
Date: Mon, 23 Oct 2023 03:16:17 +0000
Message-ID: <262580.c1774366870@nixpkgs.nixlore.dev>
In-Reply-To: <262580@nixpkgs.nixlore.dev>
References: <262580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262580#issuecomment-1774366870
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are you building this against clang 16? I can successfully build `pkgs.dante.override { stdenv = pkgs.clang16Stdenv; }` on the parent of your commit (b9e9e443a9e65726388ea4d6e74e1535cdfd8e8e) just fine. Is the build issue somehow Darwin-specific...?
