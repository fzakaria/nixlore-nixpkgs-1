From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] adr-tools: fix build
Date: Sun, 16 Feb 2025 12:29:06 +0000
Message-ID: <382539.c2661409846@nixpkgs.nixlore.dev>
In-Reply-To: <382539@nixpkgs.nixlore.dev>
References: <382539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382539#issuecomment-2661409846
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More exactly, it's broken by https://github.com/NixOS/nixpkgs/pull/379368 (i.e. the substitute is not necessary anymore).
