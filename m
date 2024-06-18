From: "Eisfunke" <Eisfunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pretix: fix defaultText for celery options
Date: Tue, 18 Jun 2024 06:40:48 +0000
Message-ID: <317814.c2175236235@nixpkgs.nixlore.dev>
In-Reply-To: <317814@nixpkgs.nixlore.dev>
References: <317814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317814#issuecomment-2175236235
X-GitHub-Login: Eisfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, actually it exists

Sorry, I mistyped: `config.services.pretix.celery.enable` (not Pretalx) was referenced and doesn't exist. And the conditional was wrong either way.

Anyway, thanks for merging!
