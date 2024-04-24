From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.6.0 -> 8.7.1
Date: Wed, 24 Apr 2024 20:29:23 +0000
Message-ID: <299580.c2075788137@nixpkgs.nixlore.dev>
In-Reply-To: <299580@nixpkgs.nixlore.dev>
References: <299580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299580#issuecomment-2075788137
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not major, but a https://github.com/curl/curl/pull/13219 https://github.com/newsboat/newsboat/issues/2728

Looks easy enough to cherry-pick a fix patch: https://github.com/NixOS/nixpkgs/pull/306633 @jpotier Can you test if that fixes `newsboat` for you?
