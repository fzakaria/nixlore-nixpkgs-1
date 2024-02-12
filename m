From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Mon, 12 Feb 2024 20:11:11 +0000
Message-ID: <287611.c1939482917@nixpkgs.nixlore.dev>
In-Reply-To: <287611@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#issuecomment-1939482917
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, okay. I'd still call it passthru.kerberosFlavor though on the off chance one might want to have some weird combo derivation with this and a similar variable for something else.
