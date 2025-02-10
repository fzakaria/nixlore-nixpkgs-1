From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Mon, 10 Feb 2025 13:43:14 +0000
Message-ID: <380249.c2648028044@nixpkgs.nixlore.dev>
In-Reply-To: <380249@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#issuecomment-2648028044
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added tests and fixed a few things.
I've decided against adding an option to enable redis because upstream doesn't support unix sockets: https://github.com/umami-software/redis-client/issues/2
