From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stalwart_1: load default web interface and spam filter rules from store
Date: Wed, 25 Nov 2026 23:31:25 +0000
Message-ID: <590402.c7177679985@nixpkgs.nixlore.dev>
In-Reply-To: <590402@nixpkgs.nixlore.dev>
References: <590402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590402#issuecomment-7177679985
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125233125.jg9MWgPdkXpHgzNLulUjMUjeVC2kULLVTzCIrjHhCYs@z>

Re the current approach: it does solve the problem of day two operation, but building stalwart is extremely costly, we certainly don't want to rebuild it whenever the spam filter is updated. Reading the store paths (or url, to be generic) from an environment variable would be more appropriated.
