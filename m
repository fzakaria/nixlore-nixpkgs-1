From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: 8.5.0 -> 8.6.0, build with libpsl
Date: Fri, 09 Feb 2024 15:45:05 +0000
Message-ID: <285295.c1936158423@nixpkgs.nixlore.dev>
In-Reply-To: <285295@nixpkgs.nixlore.dev>
References: <285295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285295#issuecomment-1936158423
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have any insight into how likely things from the curl TODO are to end up being done?  Having a NIX_LDFLAGS hack around is not great for maintainability, because dependencies of libraries can change.  I guess for curl we'd probably at least notice via nixStatic though…
