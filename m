From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: switch to UKI from bzImage
Date: Mon, 02 Jun 2025 16:43:57 +0000
Message-ID: <413039.c2931548028@nixpkgs.nixlore.dev>
In-Reply-To: <413039@nixpkgs.nixlore.dev>
References: <413039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413039#issuecomment-2931548028
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the current appoach to discover UKIs, we need this information in Bootspec ([NixOS/rfcs#165](https://github.com/NixOS/rfcs/pull/165)).

How about an putting it into an extension?

> Took a look at systemd-boot and I think it's also using bzImage

Yes, they are.

> You sure? I was using Lanzaboote AFAIK and it was using UKI (I could boot them using rEFInd.

Lanzaboote bundles kernel and initrd into an UKI on its own. Maybe we can use a similar solution, if putting UKIs in the standard bootspec (or an extension) doesn't work.
