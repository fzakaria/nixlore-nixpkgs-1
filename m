From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: enable tests on darwin
Date: Fri, 22 Nov 2024 20:46:41 +0000
Message-ID: <358248.c2494768254@nixpkgs.nixlore.dev>
In-Reply-To: <358248@nixpkgs.nixlore.dev>
References: <358248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358248#issuecomment-2494768254
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the installCheck phase gets stuck for me on darwin for v13 and v14. It works for v15 and up, though. Can anyone confirm that? Or is that a me-problem only?
