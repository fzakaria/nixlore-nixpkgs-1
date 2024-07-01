From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZeroTier One: ERROR: unable to parse local.conf (root element is not a JSON object)
Date: Mon, 01 Jul 2024 11:43:26 +0000
Message-ID: <322083.c2199924884@nixpkgs.nixlore.dev>
In-Reply-To: <322083@nixpkgs.nixlore.dev>
References: <322083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322083#issuecomment-2199924884
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I'm sure this fixes new runs, it still requires manual intervention for existing installs. Unfortunately this isn't possible if a server is only available over zerotier. Any chance of fixing being added for existing installs?

Can you test https://github.com/NixOS/nixpkgs/pull/323785 ?
