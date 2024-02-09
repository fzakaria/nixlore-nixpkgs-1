From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: 8.5.0 -> 8.6.0, build with libpsl
Date: Fri, 09 Feb 2024 14:19:19 +0000
Message-ID: <285295.c1936014373@nixpkgs.nixlore.dev>
In-Reply-To: <285295@nixpkgs.nixlore.dev>
References: <285295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285295#issuecomment-1936014373
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

curl does use pkg-config for a bunch of other libraries, so I think it's a case of getting it to do that for libpsl as well.
