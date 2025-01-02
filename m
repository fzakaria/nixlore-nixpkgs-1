From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.mkDerivation: patches with renames fail to apply
Date: Thu, 02 Jan 2025 20:43:46 +0000
Message-ID: <370363.c2568354708@nixpkgs.nixlore.dev>
In-Reply-To: <370363@nixpkgs.nixlore.dev>
References: <370363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370363#issuecomment-2568354708
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am trying fetchurl above because fetchpatch2 doesn't work for renames, it is a known issue. #32084

That’s `fetchpatch`. `fetchpatch2` can do renames.
