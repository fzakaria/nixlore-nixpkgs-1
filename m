From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/simplesamlphp: init
Date: Mon, 20 May 2024 17:34:23 +0000
Message-ID: <312251.c2120896592@nixpkgs.nixlore.dev>
In-Reply-To: <312251@nixpkgs.nixlore.dev>
References: <312251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312251#issuecomment-2120896592
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Btw, should I mention somewhere in docs that this module is supposed to work with pair with some PHP service?
> 
> Could you please elaborate further?

SimpleSAMLphp by it's own is just a library. It cannot do anything useful except authentication of users. (It can be OAuth2 provider, but I seen issues with that + nixpkgs has way more better alternatives for that use case)

For example [filesender](https://github.com/filesender) uses it.

Is it worth mentioning that main use-case of this module is pairing with other PHP services as auth provider?
