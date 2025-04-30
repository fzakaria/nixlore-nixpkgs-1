From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove -nostdlibinc flag from clang when building for android-prebuilt
Date: Wed, 30 Apr 2025 13:01:18 +0000
Message-ID: <389028.c2841900781@nixpkgs.nixlore.dev>
In-Reply-To: <389028@nixpkgs.nixlore.dev>
References: <389028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389028#issuecomment-2841900781
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh lint was green when I first opened, didn't notice there were new nix-fmt rules since then.

> make sure to follow the commit convention and PR title, I think this would have been avoided.

Do you mean prefixing with `cc-wrapper:` ? True, I did forget that, but I'm a bit lost on how that relates to the lint issue?
