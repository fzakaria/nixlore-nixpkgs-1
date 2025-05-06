From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Tue, 06 May 2025 10:21:45 +0000
Message-ID: <401798.c2854043268@nixpkgs.nixlore.dev>
In-Reply-To: <401798@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#issuecomment-2854043268
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think a ickier part is the OIDC, because Docs needs OIDC to run.
> 
> Goood point. The simplest solution here would be dex with the `mockPassword` connector. See the existing test.

I added the test with dex and minio :)
