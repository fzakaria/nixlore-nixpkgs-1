From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 3.2.0 -> 3.4.0
Date: Sun, 25 May 2025 18:35:34 +0000
Message-ID: <410596.c2907995385@nixpkgs.nixlore.dev>
In-Reply-To: <410596@nixpkgs.nixlore.dev>
References: <410596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410596#issuecomment-2907995385
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build with enableProxyServerAndClient enabled. Caused by https://github.com/savoirfairelinux/opendht/commit/2bc46e9657c94adcce2479807a0a04c2f783bd4e.
