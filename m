From: "jdvgh" <jdvgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.pyqt6
Date: Mon, 21 Oct 2024 04:59:25 +0000
Message-ID: <349903.c2425589692@nixpkgs.nixlore.dev>
In-Reply-To: <349903@nixpkgs.nixlore.dev>
References: <349903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349903#issuecomment-2425589692
X-GitHub-Login: jdvgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably related to:
https://github.com/NixOS/nixpkgs/pull/348697
and 
https://discourse.nixos.org/t/build-failure-python312packages-pyqt6-calibre-dependency/54405
I also stepped into the exact same error. For me, pyqt6 was a dependency to Anki, which now fails to build.

When building from the latest `nixos-unstable` it works for me. So maybe it is fixed already?
