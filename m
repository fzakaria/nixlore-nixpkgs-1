From: "martinholters" <martinholters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service network-addresses-<iface>.service fails if an address is already assigned to an interface.
Date: Mon, 03 Jun 2024 12:42:52 +0000
Message-ID: <306841.c2145108886@nixpkgs.nixlore.dev>
In-Reply-To: <306841@nixpkgs.nixlore.dev>
References: <306841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306841#issuecomment-2145108886
X-GitHub-Login: martinholters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've monkey-patched the change from #312317 into my configuration and that fixes it, yes.
