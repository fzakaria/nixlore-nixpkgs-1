From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix longstanding bug in lua envHook causing relative module imports to stop working
Date: Thu, 07 Mar 2024 14:00:58 +0000
Message-ID: <289135.c1983568133@nixpkgs.nixlore.dev>
In-Reply-To: <289135@nixpkgs.nixlore.dev>
References: <289135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289135#issuecomment-1983568133
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a very quick look and yeah I could not find a link with my luarocks-related changes (might still be the case though, but I use these in my fork and it works well). If you are sure this is the responsible PR, let's revert it and put it back after more rigourous testing later.

lolbinarycat has prompted us to look into lua issues and we will do so in a more orderly manner https://github.com/NixOS/nixpkgs/pull/286822 . I have some CPU capacity to run nixpkgs-review on the PRs but we will have to slow down binary cat :)

anyway thanks for asking/letting us know about the status, maintaining staging-next is hard work and we'll try to be more careful on the next merge.
