From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpspy: init at 0.6.0
Date: Wed, 29 Nov 2023 09:34:17 +0000
Message-ID: <270861.c1831536174@nixpkgs.nixlore.dev>
In-Reply-To: <270861@nixpkgs.nixlore.dev>
References: <270861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270861#issuecomment-1831536174
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the answer, but from reading the readme of the project it to me looks like a tool that isn't really depends on PHP itself to be installed.

Does it use any libraries for PHP that is version specific? Because if it isn't we can put it top level below `pkgs/by-name/ph/phpspy` instead.

If it does use anything that is version specific and that it actually matters if it's built against 8.1, 8.2 or 8.3 when using it this question can be fully ignored.
