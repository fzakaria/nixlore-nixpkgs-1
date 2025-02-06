From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetch-cargo-vendor-util.py` doesn't use proxies
Date: Thu, 06 Feb 2025 13:35:17 +0000
Message-ID: <379829.c2639849442@nixpkgs.nixlore.dev>
In-Reply-To: <379829@nixpkgs.nixlore.dev>
References: <379829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379829#issuecomment-2639849442
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought `impureEnvVars` is automatically set for every drv, which let me conclude that it's a `requests` problem. Guess I'm wrong :)
