From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riscv{32,64}-embedded: build multilib gcc by default
Date: Wed, 19 Mar 2025 00:53:02 +0000
Message-ID: <378811.c2735038535@nixpkgs.nixlore.dev>
In-Reply-To: <378811@nixpkgs.nixlore.dev>
References: <378811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378811#issuecomment-2735038535
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it has ever worked correctly, in the cross+multilib case at least. It shouldn't be hard to add, if there is a configuration that actually uses it.
