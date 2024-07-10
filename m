From: "shahinism" <shahinism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.99.0 -> 3.122.0
Date: Wed, 10 Jul 2024 16:05:44 +0000
Message-ID: <325527.c2220924308@nixpkgs.nixlore.dev>
In-Reply-To: <325527@nixpkgs.nixlore.dev>
References: <325527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325527#issuecomment-2220924308
X-GitHub-Login: shahinism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mastermindaxe could you install the old version? There is a patch to disable some tests which according to the comment should not be necessary after version 3.100.0, but it was, so I kept it untouched, but maybe we need to expand it for mac? 🤔
