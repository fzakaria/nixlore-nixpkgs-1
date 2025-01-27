From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql80: fix darwin and LLVM 19 build
Date: Mon, 27 Jan 2025 10:17:51 +0000
Message-ID: <374591.c2615348751@nixpkgs.nixlore.dev>
In-Reply-To: <374591@nixpkgs.nixlore.dev>
References: <374591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374591#issuecomment-2615348751
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems better to just backport the fix from https://github.com/mysql/mysql-server/commit/3a51d7fca76e02257f5c42b6a4fc0c5426bf0421 (if it applies)
