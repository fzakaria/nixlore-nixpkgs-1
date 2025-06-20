From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.5.0 -> 25.6.1
Date: Fri, 20 Jun 2025 06:18:51 +0000
Message-ID: <417771.c2989920524@nixpkgs.nixlore.dev>
In-Reply-To: <417771@nixpkgs.nixlore.dev>
References: <417771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417771#issuecomment-2989920524
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`webUi` removal caused a minor eval failure. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/418334
