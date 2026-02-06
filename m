From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vanilla cryptsetup doesn't have access to systemd-cryptsetup plugins (FIDO2, pkcs11, tpm2))
Date: Fri, 06 Feb 2026 05:03:32 +0000
Message-ID: <265366.c3857998487@nixpkgs.nixlore.dev>
In-Reply-To: <265366@nixpkgs.nixlore.dev>
References: <265366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265366#issuecomment-3857998487
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As indicated in #487497 we figured out how to natively make everything work without expanding closure size to include systemd :)
