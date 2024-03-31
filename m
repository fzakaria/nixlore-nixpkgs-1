From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables: restarting nftables.service destroys rules created by other services
Date: Sun, 31 Mar 2024 07:13:51 +0000
Message-ID: <286584.c2028582619@nixpkgs.nixlore.dev>
In-Reply-To: <286584@nixpkgs.nixlore.dev>
References: <286584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286584#issuecomment-2028582619
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an option for it. Please set `networking.nftables.flushRuleset` to `false`. This option is set to false by default since stateVersion "23.11".
