From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing packages when running nixos tests
Date: Tue, 31 Oct 2023 20:01:12 +0000
Message-ID: <264577.c1787950540@nixpkgs.nixlore.dev>
In-Reply-To: <264577@nixpkgs.nixlore.dev>
References: <264577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264577#issuecomment-1787950540
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jan-kouba greetings ! this is deliberate

`gitAndTools` is an alias, defined in `top-level/aliases.nix`

aliases are disallowed in nixosTests to improve the speed of evaluation

you can see it being disabled here
https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/testing/nodes.nix#L35
