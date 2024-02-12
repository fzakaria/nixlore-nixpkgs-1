From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Mon, 12 Feb 2024 20:06:40 +0000
Message-ID: <287611.c1939476928@nixpkgs.nixlore.dev>
In-Reply-To: <287611@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#issuecomment-1939476928
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what do you think about adding a field for this in meta on the two packages instead (meta.kerberosFlavor or something)?

The CI didn't seem to enjoy custom meta attributes, but there was already something like this at `passthru.implementation`. I've just reused it.
