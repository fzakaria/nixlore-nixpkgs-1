From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python12Packages.pytest-regressions: remove unused disabledTestPathss
Date: Wed, 12 Jun 2024 18:36:47 +0000
Message-ID: <319351.c2163675939@nixpkgs.nixlore.dev>
In-Reply-To: <319351@nixpkgs.nixlore.dev>
References: <319351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319351#issuecomment-2163675939
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uhm, why did ofborg add the rebuild labels here? I don't anything that would cause that many rebuilds?

Ah... because of the spelling mistake, this was probably set as an environment variable in the builder before?
