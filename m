From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.undetected-chromedriver: init at 3.5.4
Date: Sat, 01 Jun 2024 23:41:20 +0000
Message-ID: <277808.c2143630497@nixpkgs.nixlore.dev>
In-Reply-To: <277808@nixpkgs.nixlore.dev>
References: <277808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277808#issuecomment-2143630497
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks @Titaniumtown, @ToasterUwU,

I (finally) opened a [new PR for undetected chromedriver](https://github.com/NixOS/nixpkgs/pull/316536). This time I am building against the existing chromedriver nixpkgs derivation, so only linux x64, darwin x64, and darwin ARM are supported right now. Will switch over to my [electron chromedriver](https://github.com/NixOS/nixpkgs/pull/309387) package once that PR is merged, that will add support for more platforms.

For now, this will at least get the library supported on nixpkgs, even in a limited capacity. If you are still interested, feel free to check it out. Thanks !!

Cheers,
-Liam
