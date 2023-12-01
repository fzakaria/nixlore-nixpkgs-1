From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.cryptography: 41.0.3 -> 41.0.5, python311Packages.cryptography-vectors: 41.0.3 -> 41.0.5
Date: Fri, 01 Dec 2023 00:21:50 +0000
Message-ID: <270452.c1835057960@nixpkgs.nixlore.dev>
In-Reply-To: <270452@nixpkgs.nixlore.dev>
References: <270452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270452#issuecomment-1835057960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg for darwin always fails when targeting staging and aarch64-linux fails because cargo fails. Should both be fine when in staging-next.
