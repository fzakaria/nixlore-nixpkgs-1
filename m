From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twig-language-server: init at 0.5.1
Date: Sun, 10 Nov 2024 20:36:19 +0000
Message-ID: <355056.c2466908881@nixpkgs.nixlore.dev>
In-Reply-To: <355056@nixpkgs.nixlore.dev>
References: <355056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355056#issuecomment-2466908881
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did not find a viable license hence the omission.

I think the right thing to do here is use `unfree`. It's unfortunate but without a clear license it's not suitable to cache in hydra/etc. (Might be worth asking the upstream for clarification!)
