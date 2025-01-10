From: "siddharth-narayan" <siddharth-narayan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_quantum: init at 3.3.2
Date: Fri, 10 Jan 2025 08:25:31 +0000
Message-ID: <364167.c2582041371@nixpkgs.nixlore.dev>
In-Reply-To: <364167@nixpkgs.nixlore.dev>
References: <364167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364167#issuecomment-2582041371
X-GitHub-Login: siddharth-narayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any upcoming user of this in nixpkgs?

I'm not aware of any people in particular, but given that oqs-provider and liboqs were added recently, it does seem like there's at least some people who would find this useful.

> Are there any other OpenSSL providers besides TPM 2.0, esdm and oqs we can build/test this with?

```with-providers``` should work with any providers, although I don't know of any others

> I'm also not really happy with introducing a default package for every provider combination.

Me neither :( unfortunately I don't know if there's a better way; Nix forces us to declare everything about the package, right?

> We probably should update master/unstable to OpenSSL 3.4.0 on the go

Do you mean that should happen in this PR?
