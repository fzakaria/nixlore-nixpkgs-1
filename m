From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seafile: add persistent user, configurable storage path, and gc service
Date: Wed, 05 Jun 2024 04:55:12 +0000
Message-ID: <290104.c2148853795@nixpkgs.nixlore.dev>
In-Reply-To: <290104@nixpkgs.nixlore.dev>
References: <290104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290104#issuecomment-2148853795
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seahub needs to be updated anyways so it can build again, version 10 is using django 3 (marked insecure), and there's no PR yet to update to 11. I'll take a look at this again once that PR's in motion.
