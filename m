From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish75: init at 7.5.0
Date: Tue, 23 Jul 2024 21:50:52 +0000
Message-ID: <308604.c2246376594@nixpkgs.nixlore.dev>
In-Reply-To: <308604@nixpkgs.nixlore.dev>
References: <308604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308604#issuecomment-2246376594
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sha256` -> `hash` conversion exposed an eval failure. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/329515
