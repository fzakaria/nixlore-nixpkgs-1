From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plocate prints results twice with default configuration
Date: Wed, 17 Jan 2024 14:14:48 +0000
Message-ID: <281271.c1895899565@nixpkgs.nixlore.dev>
In-Reply-To: <281271@nixpkgs.nixlore.dev>
References: <281271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281271#issuecomment-1895899565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be personally fine to just drop support for a custom place for the db. If people really want to have it somewhere else they could symlink it. Then we don't need a wrapper or to worry about the env.
