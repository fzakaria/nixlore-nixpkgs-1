From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hermes-json: fix vendored simdjson with clang-19
Date: Wed, 13 Nov 2024 13:38:23 +0000
Message-ID: <355529.c2473648599@nixpkgs.nixlore.dev>
In-Reply-To: <355529@nixpkgs.nixlore.dev>
References: <355529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355529#issuecomment-2473648599
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure there is, just override the `src`, but we generally prefer patching because it makes it more transparent how we are modifying packages and it automatically fails to apply when the fix is released by upstream.
