From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl_3_4: init at 3.4.1; openssl_3_3: remove; openssl_3: 3.0.15 -> 3.0.16
Date: Thu, 06 Feb 2025 12:30:04 +0000
Message-ID: <372733.c2639696851@nixpkgs.nixlore.dev>
In-Reply-To: <372733@nixpkgs.nixlore.dev>
References: <372733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372733#issuecomment-2639696851
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to integrate this upstream fix in this PR? https://github.com/openssl/openssl/pull/26469

Currently, openssl is subtly broken on some `aarch64-linux` like Graviton
