From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getOptionalAttrs: init
Date: Wed, 27 Mar 2024 03:16:33 +0000
Message-ID: <269586.c2021848589@nixpkgs.nixlore.dev>
In-Reply-To: <269586@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586#issuecomment-2021848589
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about `getOptionalAttrs`? It's close to both `getAttrs` and `optionalAttrs`, both of which are relevant, and quite consistent. It also avoids `exists`, which hasn't been used in a context like this in the library, and reminds me of first-order logic, which is not relevant here.

Now it's called `getOptionalAttrs`.
