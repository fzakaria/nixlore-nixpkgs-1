From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add environmentFile option
Date: Sat, 26 Oct 2024 18:27:09 +0000
Message-ID: <350944.r2397316935@nixpkgs.nixlore.dev>
In-Reply-To: <350944@nixpkgs.nixlore.dev>
References: <350944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350944#pullrequestreview-2397316935
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like the feature, but I'm not really happy with the naming because it doesn't directly imply that it's for environment variables. In almost all other services such an option is called `environmentFile`. If you're really unhappy with that name, I can live with other names if they have something like env/environment in them.
