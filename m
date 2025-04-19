From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coredns: 1.11.3 -> 1.12.1
Date: Sat, 19 Apr 2025 21:39:31 +0000
Message-ID: <400104.r2780097287@nixpkgs.nixlore.dev>
In-Reply-To: <400104@nixpkgs.nixlore.dev>
References: <400104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400104#pullrequestreview-2780097287
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you get rid of `with lib;` in `meta` please?
