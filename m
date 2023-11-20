From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osl: fix build, 1.12.13.0 -> 1.12.14.0
Date: Mon, 20 Nov 2023 19:12:24 +0000
Message-ID: <268670.c1819651315@nixpkgs.nixlore.dev>
In-Reply-To: <268670@nixpkgs.nixlore.dev>
References: <268670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268670#issuecomment-1819651315
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

segfault on darwin. I assume it used to build on darwin because of optional depndency on libxml2
