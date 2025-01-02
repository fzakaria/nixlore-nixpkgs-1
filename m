From: "markus-heinrich" <markus-heinrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwbxml: fix build
Date: Thu, 02 Jan 2025 22:50:45 +0000
Message-ID: <367723.c2568479197@nixpkgs.nixlore.dev>
In-Reply-To: <367723@nixpkgs.nixlore.dev>
References: <367723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367723#issuecomment-2568479197
X-GitHub-Login: markus-heinrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir thanks for testing and the suggestion for improvement. Following `libwbxml`'s [INSTALL](https://github.com/libwbxml/libwbxml/blob/master/INSTALL) file, I set `platforms = platforms.unix`, so `i686-darwin`, `aarch64-darwin` and `armv7a-darwin` are covered as well.
