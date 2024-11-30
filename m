From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Sat, 30 Nov 2024 03:07:05 +0000
Message-ID: <357229.r2470689954@nixpkgs.nixlore.dev>
In-Reply-To: <357229@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#pullrequestreview-2470689954
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If I have the time I'll try to actually test this module out locally -- but for now, this looks great!

The only other recommendation I would have is creating a [VM test](https://nixos.org/manual/nixos/stable/index.html#sec-nixos-tests) for this module, even if it's as simple as pinging the service once it's up. It's a great way to make sure things are working at a basic level, and helps a ton with updating the module and the package itself. Ping me again if you need any help with it :)

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
