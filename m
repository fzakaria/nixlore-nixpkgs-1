From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gaphor: 2.8.2 -> 2.26.0
Date: Sun, 07 Jul 2024 08:17:48 +0000
Message-ID: <316688.r2161809380@nixpkgs.nixlore.dev>
In-Reply-To: <316688@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688#pullrequestreview-2161809380
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Doesn't build for me:
```
Checking runtime dependencies for gaphor-2.25.1-py3-none-any.whl
  - defusedxml<0.8.0,>=0.7.1 not satisfied by version 0.8.0rc2
```
I used `nixpkgs-review pr 316688` on AMD64
