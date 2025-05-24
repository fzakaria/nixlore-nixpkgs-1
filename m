From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.sourceHighlight
Date: Sat, 24 May 2025 06:15:45 +0000
Message-ID: <406659.c2906493373@nixpkgs.nixlore.dev>
In-Reply-To: <406659@nixpkgs.nixlore.dev>
References: <406659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406659#issuecomment-2906493373
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely a `libtool` limitation: https://savannah.gnu.org/support/index.php?111193
