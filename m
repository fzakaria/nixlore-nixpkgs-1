From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vm build via linux-builder vm sometimes fails on macOS when copying files to nix-store-image
Date: Tue, 05 Mar 2024 17:12:16 +0000
Message-ID: <292737.c1979252498@nixpkgs.nixlore.dev>
In-Reply-To: <292737@nixpkgs.nixlore.dev>
References: <292737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292737#issuecomment-1979252498
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe add some margin? The image may be written to later in some usages of that function, e.g. block level copy on write for a VM.
