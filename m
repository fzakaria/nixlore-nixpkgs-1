From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice: still 7.6 -> 24.2, fresh 24.2 -> 24.8, more cleanups, more system deps
Date: Fri, 23 Aug 2024 20:01:29 +0000
Message-ID: <336839.c2307733370@nixpkgs.nixlore.dev>
In-Reply-To: <336839@nixpkgs.nixlore.dev>
References: <336839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336839#issuecomment-2307733370
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The oodos are also broken on master by some aiohttp Python 3.10 thing that I don't want to investigate. powerdns-admin is broken by distutils removal. Skipped gotenberg because that would require me to build a Chromium and I was more worried about xmlsec than Libreoffice anyway.
