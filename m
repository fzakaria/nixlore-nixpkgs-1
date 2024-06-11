From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on staging
Date: Tue, 11 Jun 2024 10:25:55 +0000
Message-ID: <318674.c2160386640@nixpkgs.nixlore.dev>
In-Reply-To: <318674@nixpkgs.nixlore.dev>
References: <318674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318674#issuecomment-2160386640
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like maybe we should not enable this by default for clang stdenv until we have a mechanism to filter Clang hardening flags by target?
