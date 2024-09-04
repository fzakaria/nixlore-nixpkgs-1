From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: restart caddy on config change when "enableReload" is turned off
Date: Wed, 04 Sep 2024 10:09:44 +0000
Message-ID: <335983.r2279611198@nixpkgs.nixlore.dev>
In-Reply-To: <335983@nixpkgs.nixlore.dev>
References: <335983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335983#pullrequestreview-2279611198
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have not tested it, but this change seems fundamentally correct to me, given that this Caddy module uses `--config /etc/caddy/caddy_config`, so the `ExecStart` line does not  change if the config content is changed, and thus NixOS would not restart the service unit.

Reviewed-by: nh2 <nh2@users.noreply.github.com>
