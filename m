From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stalwart-mail.webadmin
Date: Sun, 03 Nov 2024 16:13:41 +0000
Message-ID: <352874.c2453481727@nixpkgs.nixlore.dev>
In-Reply-To: <352874@nixpkgs.nixlore.dev>
References: <352874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352874#issuecomment-2453481727
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orzklv You need to override the correct package. https://github.com/kolyma-labs/instances/blob/main/nixos/kolyma-1/services/mail.nix#L39
