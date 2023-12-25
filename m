From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir-ls does not have up-to-date script files
Date: Mon, 25 Dec 2023 04:19:52 +0000
Message-ID: <276573.c1868719934@nixpkgs.nixlore.dev>
In-Reply-To: <276573@nixpkgs.nixlore.dev>
References: <276573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276573#issuecomment-1868719934
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, thank you for the report!

in the install phase of elixir-ls, we do try to copy everything that is released into the derivation
`    cp -Rv release $out/lib`

The fix could be straightforward, if you know where the launch.fish file is and where it should be copied.

I'm a bit short on time at the moment, but I would be happy to review a PR if anyone is interested in contributing.
