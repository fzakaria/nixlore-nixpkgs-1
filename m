From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntk: fix build
Date: Mon, 15 Jul 2024 19:35:52 +0000
Message-ID: <327462.c2229241559@nixpkgs.nixlore.dev>
In-Reply-To: <327462@nixpkgs.nixlore.dev>
References: <327462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327462#issuecomment-2229241559
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`non` was failing before, it's related to `waf` as well but in a less trivial way
