From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: 0.9.36 -> 0.9.38
Date: Mon, 28 Apr 2025 17:29:31 +0000
Message-ID: <401550.c2835979987@nixpkgs.nixlore.dev>
In-Reply-To: <401550@nixpkgs.nixlore.dev>
References: <401550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401550#issuecomment-2835979987
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while building I saw some message about nextjs telemetry, see: https://nextjs.org/telemetry

I think we should probably set the environment variable `NEXT_TELEMETRY_DISABLED=1`, but where would we do that? In the configure or prebuild phase?
