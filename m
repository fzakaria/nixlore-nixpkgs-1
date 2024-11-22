From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Renovate service restart loop
Date: Fri, 22 Nov 2024 09:38:46 +0000
Message-ID: <358028.c2493333047@nixpkgs.nixlore.dev>
In-Reply-To: <358028@nixpkgs.nixlore.dev>
References: <358028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358028#issuecomment-2493333047
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick response! I've had a look through #334557, and considering all the arguments and counter-arguments I wonder whether making the type configurable might be a good compromise. I definitely do not ever want Renovate to run more than scheduled, and I can absolutely live with `nixos-rebuild` taking a few minutes extra for the single relevant host.
