From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add nginx.virtualHost option
Date: Thu, 01 Aug 2024 21:53:55 +0000
Message-ID: <331618.c2264077322@nixpkgs.nixlore.dev>
In-Reply-To: <331618@nixpkgs.nixlore.dev>
References: <331618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331618#issuecomment-2264077322
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. I guess not technically, but it feels more intuitive to me. Sure, you can use `config.services.nextcloud.hostName` (personally I have the hostname defined in a `let` binding), but having the nginx config right in the module makes the most obvious solution also the safest one, which seems beneficial.

This also makes the option more discoverable on sites like MyNixOS, but I understand that might not be considered a good argument.
