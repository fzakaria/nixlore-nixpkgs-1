From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Sun, 02 Feb 2025 20:29:35 +0000
Message-ID: <362637.c2629543323@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2629543323
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another boost version (1.87), another breakage:
https://www.boost.io/doc/libs/latest/doc/html/boost_asio/history.html
the `io_service` alias no longer exists, will probably have to subsituted with `io_context` 

For now, I'll just lock boost to v1.86
