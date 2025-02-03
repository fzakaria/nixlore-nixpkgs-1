From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: Still laggy on nixos
Date: Mon, 03 Feb 2025 12:23:47 +0000
Message-ID: <378829.c2630801160@nixpkgs.nixlore.dev>
In-Reply-To: <378829@nixpkgs.nixlore.dev>
References: <378829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378829#issuecomment-2630801160
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is that we can't really act on anything without proof that the Vesktop built via Nix is measurably and reproducibly slower than Vesktop built by upstream. It could be that Vesktop/Vencord itself is slow — such is the reality of a Discord mod relying on querying the DOM and reacting to every single update. It could be that there is a hardware/driver issue on your end. We can't really know for certain, and without a detailed report and a clear culprit there is nothing for us to do.
