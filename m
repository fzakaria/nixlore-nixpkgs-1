From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages/aliases: init
Date: Sun, 31 Mar 2024 14:59:26 +0000
Message-ID: <297218.c2028787470@nixpkgs.nixlore.dev>
In-Reply-To: <297218@nixpkgs.nixlore.dev>
References: <297218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297218#issuecomment-2028787470
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it make sense to keep a mechanism for deprecation in place for future use?

Or just use `allowAliases = false;` if you really don't want aliasing behavior.

> sounds good to me

To clarify, this was remove the warnings, and make them into `throw`s
