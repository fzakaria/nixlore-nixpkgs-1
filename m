From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playwright-driver: Can't find webkit
Date: Thu, 01 May 2025 02:34:06 +0000
Message-ID: <398324.c2843948553@nixpkgs.nixlore.dev>
In-Reply-To: <398324@nixpkgs.nixlore.dev>
References: <398324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398324#issuecomment-2843948553
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Twiggeh can you test your project with browsers from this PR https://github.com/NixOS/nixpkgs/pull/392971 and `export PLAYWRIGHT_HOST_PLATFORM_OVERRIDE="ubuntu-24.04"`. webkit worked in my test.
