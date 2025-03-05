From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Wed, 05 Mar 2025 07:26:17 +0000
Message-ID: <377643.r2660189120@nixpkgs.nixlore.dev>
In-Reply-To: <377643@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#pullrequestreview-2660189120
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since tags weren't reset/removed, nor source did change, i'd suggest not replacing the version itself with 0, you can use 1.2.2-unstable-DATE.

And probably additionally specify that you moved it to /by-name
