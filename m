From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mokuro: 0.2.1 -> 0.2.2
Date: Sun, 09 Feb 2025 04:43:49 +0000
Message-ID: <380446.c2646066818@nixpkgs.nixlore.dev>
In-Reply-To: <380446@nixpkgs.nixlore.dev>
References: <380446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380446#issuecomment-2646066818
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixes #380380
> 
> The error was a runtime error, and we don't run pytest tests for this package, so it went unnoticed.

Should we add the pytest while we're at it?
