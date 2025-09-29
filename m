From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] leancrypto: init at 1.9.1, gnutls: build with leancrypto for PQC
Date: Mon, 29 Sep 2025 17:52:08 +0000
Message-ID: <388091.c3348280237@nixpkgs.nixlore.dev>
In-Reply-To: <388091@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091#issuecomment-3348280237
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250929175208.7bRpn5v3hObRltO6RijmKRfcCquRCjfr_6mWCzQB86w@z>

No other software than gnutls currently uses leancrypto, therefore it should be safe to disable ASN.1 handling in the default build (also in other Linux distributions).
