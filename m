From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brian2: fix build
Date: Fri, 15 Nov 2024 04:49:49 +0000
Message-ID: <355662.c2477955813@nixpkgs.nixlore.dev>
In-Reply-To: <355662@nixpkgs.nixlore.dev>
References: <355662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355662#issuecomment-2477955813
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python/cpython/issues/117692 We need to disable following test on 
any version lower than python311.
