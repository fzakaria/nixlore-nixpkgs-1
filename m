From: "JeremiahSecrist" <JeremiahSecrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-pkcs11: fix fapi configure option; init tpm2-pkcs11-{fapi,esapi}
Date: Mon, 07 Apr 2025 22:48:03 +0000
Message-ID: <396751.c2784800737@nixpkgs.nixlore.dev>
In-Reply-To: <396751@nixpkgs.nixlore.dev>
References: <396751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396751#issuecomment-2784800737
X-GitHub-Login: JeremiahSecrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possibly, and I'm also considering disabling FAPI support by default since everyone seems to report problems with it...

I can agree with this notion I'm also not aware of many nix users who use this feature, but we should consider adding a warning about default changing should we go down this route? That way the few users that did use it by default get notified ?
