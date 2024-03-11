From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: make user configurable
Date: Mon, 11 Mar 2024 11:05:29 +0000
Message-ID: <287873.c1988180008@nixpkgs.nixlore.dev>
In-Reply-To: <287873@nixpkgs.nixlore.dev>
References: <287873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287873#issuecomment-1988180008
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way forward that I can see:

I think documenting dynamic systemd users is a worthwhile goal. Maybe we could add `user`, `group` and `dynamicUser` to https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=systemd.services.%3Cname%3E

Then this PR could just be documentation for how to use them with lldap.
