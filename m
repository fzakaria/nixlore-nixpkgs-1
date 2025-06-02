From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: fix running pull_request_event
Date: Mon, 02 Jun 2025 18:38:02 +0000
Message-ID: <413320.c2931990682@nixpkgs.nixlore.dev>
In-Reply-To: <413320@nixpkgs.nixlore.dev>
References: <413320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413320#issuecomment-2931990682
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. The pull_request events don't run. actionlint is complaining, too. I can't use `if: secrets`... mhhhh...
