From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 18 Jun 2024 01:09:31 +0000
Message-ID: <299309.c2174717580@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2174717580
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also also: Couldn't we keep the `secrets.oidcIssuerPrivateKeyFile` option and do whatever templating shenanigans authelia needs to support this, inside the module?

i.e. use the recommended template yml as a `writeText`, until https://github.com/NixOS/nixpkgs/issues/319716 is resolved)?
