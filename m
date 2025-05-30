From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: roccat-tools
Date: Fri, 30 May 2025 12:16:48 +0000
Message-ID: <410087.c2922239470@nixpkgs.nixlore.dev>
In-Reply-To: <410087@nixpkgs.nixlore.dev>
References: <410087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410087#issuecomment-2922239470
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this is just a nixos eval fail. It will become a package failure once https://github.com/NixOS/nixpkgs/pull/409564 hits repos. udev itself will skip broken rule lines, so restoring old behavior would be writing a patch that explicitly removes those broken rule lines.
