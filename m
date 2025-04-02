From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: when building with js backend, output jsexe directory alongside executable
Date: Wed, 02 Apr 2025 00:03:39 +0000
Message-ID: <383528.c2770941490@nixpkgs.nixlore.dev>
In-Reply-To: <383528@nixpkgs.nixlore.dev>
References: <383528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383528#issuecomment-2770941490
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need it?

Well that's where all the javascript is? Including the externs file.
Unless one is compiling for node, that's needed?
