From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: disable some tests on FreeBSD
Date: Mon, 18 Nov 2024 00:08:36 +0000
Message-ID: <356761.c2481691693@nixpkgs.nixlore.dev>
In-Reply-To: <356761@nixpkgs.nixlore.dev>
References: <356761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356761#issuecomment-2481691693
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

are you 100% sure about that? the diff should only affect the evaluation if the host platform is FreeBSD...
