From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsperf: add musl fix
Date: Mon, 13 Jan 2025 21:56:14 +0000
Message-ID: <370881.c2588303210@nixpkgs.nixlore.dev>
In-Reply-To: <370881@nixpkgs.nixlore.dev>
References: <370881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370881#issuecomment-2588303210
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried adding `-D_POSIX_C_SOURCE=200112L` to NIX_CFLAGS_COMPILE?
