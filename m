From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind.dnsutils: remove reference to main output
Date: Sun, 16 Feb 2025 21:10:55 +0000
Message-ID: <382577.c2661619972@nixpkgs.nixlore.dev>
In-Reply-To: <382577@nixpkgs.nixlore.dev>
References: <382577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382577#issuecomment-2661619972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that is coming from https://gitlab.isc.org/isc-projects/bind9/-/blob/main/bin/named/config.c#L325

We might want to overwrite that to just /etc/bind.keys?
