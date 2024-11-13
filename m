From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brian2: fix build
Date: Wed, 13 Nov 2024 22:58:24 +0000
Message-ID: <355662.c2474994037@nixpkgs.nixlore.dev>
In-Reply-To: <355662@nixpkgs.nixlore.dev>
References: <355662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355662#issuecomment-2474994037
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff Are there any idea about scipy with numpy2? A simply solution is don't use numpy like now. It will cause a compilaion error then numpy will be disabled.
