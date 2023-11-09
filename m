From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpp: fix build with clang 16
Date: Thu, 09 Nov 2023 15:10:14 +0000
Message-ID: <266390.c1804015170@nixpkgs.nixlore.dev>
In-Reply-To: <266390@nixpkgs.nixlore.dev>
References: <266390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266390#issuecomment-1804015170
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emmm, the fix on the Homebrew side is weird: `readlink` is clearly available in `<unistd.h>`, how did the configure phase ignore it?
