From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.phonenumberslite: init at 8.13.39
Date: Fri, 30 Aug 2024 05:27:27 +0000
Message-ID: <338283.c2320099120@nixpkgs.nixlore.dev>
In-Reply-To: <338283@nixpkgs.nixlore.dev>
References: <338283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338283#issuecomment-2320099120
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pretix fails to build with
```
Checking runtime dependencies for pretix-2024.8.0-py3-none-any.whl
  - psycopg2-binary not installed
```
Any idea why?
