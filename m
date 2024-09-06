From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.brother-ql: switch to maintained fork
Date: Fri, 06 Sep 2024 21:52:56 +0000
Message-ID: <328273.c2334859134@nixpkgs.nixlore.dev>
In-Reply-To: <328273@nixpkgs.nixlore.dev>
References: <328273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328273#issuecomment-2334859134
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jesskay  these are all valid attributes `python312Packages.foobar` `python311Packages.foobar` `python3Packages.foobar`

but only commit messages with specific version, eg `python312Packages.foobar` will trigger ofborg to build the attribute
