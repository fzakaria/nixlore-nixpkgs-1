From: "SebRut" <SebRut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tuxedo-keyboard
Date: Thu, 25 Jul 2024 18:48:13 +0000
Message-ID: <329383.c2251183089@nixpkgs.nixlore.dev>
In-Reply-To: <329383@nixpkgs.nixlore.dev>
References: <329383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329383#issuecomment-2251183089
X-GitHub-Login: SebRut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrading the kernel to 6.9 fixes the build. As `tuxedo-keyboard` is deprecated long fix could be something like `tuxedo-drivers` from https://github.com/NixOS/nixpkgs/pull/293017.
