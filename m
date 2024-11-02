From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook-xsltng: init at 2.5.0
Date: Sat, 02 Nov 2024 15:44:21 +0000
Message-ID: <352804.c2453027351@nixpkgs.nixlore.dev>
In-Reply-To: <352804@nixpkgs.nixlore.dev>
References: <352804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352804#issuecomment-2453027351
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right. That's a bit more than I planned, but I can see the advantage of having a checkout get everything. I assume that you can run the git submodule commands before the network connections are blocked.

Yes. But no need now! I've made a simple patch so that the URLs refer to local resources that are downloaded by Nix lazily on need. The only limitation left is `saxonche`.
