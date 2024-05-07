From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 4.2.1 -> 4.3.0
Date: Tue, 07 May 2024 17:12:42 +0000
Message-ID: <309851.c2098930151@nixpkgs.nixlore.dev>
In-Reply-To: <309851@nixpkgs.nixlore.dev>
References: <309851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309851#issuecomment-2098930151
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm ignoring the `x86_64-linux` timeout error in ofborg, since r-ryantm was able to build it on that platform successfully. I'm also not waiting for `aarch64-darwin`, as the `x86_64-darwin` build succeeded and usually that's a good indication.
