From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.addMetaAttrs: use overrideAttrs when available
Date: Tue, 08 Jul 2025 21:14:52 +0000
Message-ID: <423615.c3050320277@nixpkgs.nixlore.dev>
In-Reply-To: <423615@nixpkgs.nixlore.dev>
References: <423615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423615#issuecomment-3050320277
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I wasn't sure about was how to cleanly get a `callPackage` in a test, so that this can be properly tested; though we can ofc skip testing given it's in misc.
