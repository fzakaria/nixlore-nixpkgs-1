From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui: 4.9.5 -> 4.9.6
Date: Wed, 23 Apr 2025 10:03:46 +0000
Message-ID: <400949.c2823770068@nixpkgs.nixlore.dev>
In-Reply-To: <400949@nixpkgs.nixlore.dev>
References: <400949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400949#issuecomment-2823770068
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python mismatch is problematic, but doesn't block the final ProtonVPN build application. Since to my knowledge, there isn't any other application that depends on this library, I think we can remove the broken tag from it and track this issue separately in: https://github.com/NixOS/nixpkgs/issues/401088
