From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrpeach: fix GCC 14 build
Date: Mon, 06 Jan 2025 18:18:08 +0000
Message-ID: <371495.c2573659054@nixpkgs.nixlore.dev>
In-Reply-To: <371495@nixpkgs.nixlore.dev>
References: <371495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371495#issuecomment-2573659054
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perror only takes a single argument, so it will be slightly more complicated.
