From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: The option `services.nextcloud.phpOptions' is used but not defined.
Date: Sun, 24 Mar 2024 18:13:19 +0000
Message-ID: <298694.c2016891291@nixpkgs.nixlore.dev>
In-Reply-To: <298694@nixpkgs.nixlore.dev>
References: <298694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298694#issuecomment-2016891291
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was not defined because I was missing the `enable = true;` apparently. Error goes away if I add it . My bad
