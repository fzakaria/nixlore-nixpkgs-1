From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: procmail aarch64 cross build failure.
Date: Tue, 25 Jun 2024 12:57:52 +0000
Message-ID: <306096.c2188868582@nixpkgs.nixlore.dev>
In-Reply-To: <306096@nixpkgs.nixlore.dev>
References: <306096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306096#issuecomment-2188868582
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following sed magic also makes it build with standard QEMU `sed -i $'/This actually can\'t happen/i : ; fi ; if false ; then' src/autoconf`
