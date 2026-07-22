From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: 0.15.2 -> 0.15.5
Date: Wed, 22 Jul 2026 11:10:22 +0000
Message-ID: <298594.c5045081122@nixpkgs.nixlore.dev>
In-Reply-To: <298594@nixpkgs.nixlore.dev>
References: <298594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298594#issuecomment-5045081122
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on https://github.com/NixOS/nixpkgs/pull/200150#issuecomment-1874602246,  are whatever regressions there were fixed in some of the more recent patchelf releases?

Normally `patchelf` should point to the latest version, and we should only use older versions where necessary. Having a `patchelfUnstable` doesn't honor this naming scheme, so it would be good if this could be fixed.

(cc @Mic92)
