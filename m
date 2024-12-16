From: "Lilacious" <Lilacious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Drop CAP_NET_BIND_SERVICE capability
Date: Mon, 16 Dec 2024 20:21:30 +0000
Message-ID: <363816.c2546647931@nixpkgs.nixlore.dev>
In-Reply-To: <363816@nixpkgs.nixlore.dev>
References: <363816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363816#issuecomment-2546647931
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a good idea to add in an assertion error if `services.murmur.port` is below 1024 and change the description accordingly.
