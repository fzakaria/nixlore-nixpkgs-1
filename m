From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: _decimal extension module gets removed on darwin
Date: Thu, 07 Nov 2024 02:04:59 +0000
Message-ID: <354088.c2461167160@nixpkgs.nixlore.dev>
In-Reply-To: <354088@nixpkgs.nixlore.dev>
References: <354088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354088#issuecomment-2461167160
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly fallout from https://github.com/NixOS/nixpkgs/commit/0d7d9280d36ba0562cab76b60e2d750b2a1695a9?

Is Python setting the rpath itself, or is there something funky with the libmpdec package’s install name?
