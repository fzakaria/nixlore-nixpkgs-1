From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Sun, 16 Feb 2025 19:11:32 +0000
Message-ID: <378737.c2661575166@nixpkgs.nixlore.dev>
In-Reply-To: <378737@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#issuecomment-2661575166
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the OpenSSL tests are skipped because they rely on OpenSSL 1, which I suspect (or hope) is soon going to be removed from nixpkgs. I tried to make them work, but I don’t believe that it is worth the effort.
