From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.factorio: remove `with lib;`
Date: Mon, 02 Sep 2024 21:35:18 +0000
Message-ID: <338052.c2325318754@nixpkgs.nixlore.dev>
In-Reply-To: <338052@nixpkgs.nixlore.dev>
References: <338052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338052#issuecomment-2325318754
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken something

`lib.strings.lib.escapeShellArg`

I assume this does not need two libs?
