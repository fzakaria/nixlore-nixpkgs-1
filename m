From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: only build with valgrind if available on host platform
Date: Thu, 29 Aug 2024 07:26:45 +0000
Message-ID: <337065.r2267895379@nixpkgs.nixlore.dev>
In-Reply-To: <337065@nixpkgs.nixlore.dev>
References: <337065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337065#pullrequestreview-2267895379
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Now it's a NOOP on the platforms valgrind is available on, so LGTM.

Reviewed-by: skeuchel <skeuchel@users.noreply.github.com>
