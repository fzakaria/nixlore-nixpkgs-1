From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildOctavePackage: add passthru tests
Date: Sun, 08 Jun 2025 01:17:40 +0000
Message-ID: <411718.c2953366537@nixpkgs.nixlore.dev>
In-Reply-To: <411718@nixpkgs.nixlore.dev>
References: <411718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411718#issuecomment-2953366537
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of note, as stated in the op, the `pkg install` test did detect https://github.com/NixOS/nixpkgs/pull/406300. It may not be because of octave however it may be the rest of the stdenv machinery, seeing as the failure was that the library it tried to link to was not found.
