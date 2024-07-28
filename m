From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nh: system fails to boot if `flake` is not set/set to a wrong value
Date: Sun, 28 Jul 2024 04:25:25 +0000
Message-ID: <330571.c2254338814@nixpkgs.nixlore.dev>
In-Reply-To: <330571@nixpkgs.nixlore.dev>
References: <330571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330571#issuecomment-2254338814
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I'm misunderstanding your point, isn't this kind of behaviour fairly logical? If you set something to a weird value, it should be expected that it breaks. It's not really easy to have assertions to protect from this either, since the value of the flake can't be known from just nixpkgs side.
