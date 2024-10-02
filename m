From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: remove `with lib;`
Date: Wed, 02 Oct 2024 07:55:23 +0000
Message-ID: <343476.c2387848102@nixpkgs.nixlore.dev>
In-Reply-To: <343476@nixpkgs.nixlore.dev>
References: <343476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343476#issuecomment-2387848102
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, I did not have tunnels configured, therefore this did not show up. There was a surrounding `with types;` which prevented this and this is the motivation behind removing those. It should be fixed by the referenced PR.
