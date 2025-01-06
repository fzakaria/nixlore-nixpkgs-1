From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4: fix darwin build
Date: Mon, 06 Jan 2025 18:51:14 +0000
Message-ID: <371520.c2573711972@nixpkgs.nixlore.dev>
In-Reply-To: <371520@nixpkgs.nixlore.dev>
References: <371520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371520#issuecomment-2573711972
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit of a hack, but it seemed safer than trying to upgrade the embedded zlib, and it doesn't look like the build system is set up to use an external zlib.
