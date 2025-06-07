From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: only listen on ipv6 if enabled
Date: Sat, 07 Jun 2025 19:41:59 +0000
Message-ID: <410501.c2952931840@nixpkgs.nixlore.dev>
In-Reply-To: <410501@nixpkgs.nixlore.dev>
References: <410501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410501#issuecomment-2952931840
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the new nixos test appears to pass even without the associated module changes. actually, i just set `networking.enableIPv6 = false;` on my own machine and BIND seems to have no problem even with the `listen-on-v6 port 53 { any; };` config (though of course `dig @::1 my-query` gets no response).

can you provide more context for this patch?
