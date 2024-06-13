From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: 0.7.0 -> 0.7.1
Date: Thu, 13 Jun 2024 17:47:45 +0000
Message-ID: <315216.c2166433622@nixpkgs.nixlore.dev>
In-Reply-To: <315216@nixpkgs.nixlore.dev>
References: <315216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315216#issuecomment-2166433622
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. afaicr, qt6.callPackage is being discouraged;
2. it can be easily removed (just some minor refactorings): https://github.com/NixOS/nixpkgs/pull/309064
