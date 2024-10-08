From: "sgvictorino" <sgvictorino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liboqs: 0.10.1 -> 0.11.0, oqs-provider: 0.6.1 -> 0.7.0
Date: Tue, 08 Oct 2024 20:39:08 +0000
Message-ID: <347312.c2400778295@nixpkgs.nixlore.dev>
In-Reply-To: <347312@nixpkgs.nixlore.dev>
References: <347312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347312#issuecomment-2400778295
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch just needed to reflect that upstream has stopped hardcoding `OPENSSL_ROOT_DIR` under Linux (https://github.com/open-quantum-safe/liboqs/commit/4f8c9e2c672340c0f0d13421c8ae95f6a1557c2d#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20a).
