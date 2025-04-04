From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport 24.11] jetbrains.plugins: update
Date: Fri, 04 Apr 2025 07:58:54 +0000
Message-ID: <393659.c2777866196@nixpkgs.nixlore.dev>
In-Reply-To: <393659@nixpkgs.nixlore.dev>
References: <393659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393659#issuecomment-2777866196
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> idea-ultimate and pycharm-professional are now working perfectly

That is very good to hear!

> The build fails with error: Plugin with id 9568 does not support IDE idea-community.

This is due to the plugin with id `9568` (it is the plugin "go") not being marked compatible with other IDEs than Goland and IDEA Ultimate. This is also correct as per [upstreams documentation](https://plugins.jetbrains.com/plugin/9568-go).

> but they don't work even on nixpkgs-unstable

That also makes that unrelated to this PR. If you want to use these plugins, make sure you are using IDEs that are compatible.
