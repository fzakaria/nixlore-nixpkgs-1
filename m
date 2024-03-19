From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby 3.1.2 broken when using ca-derivations
Date: Tue, 19 Mar 2024 22:16:57 +0000
Message-ID: <278334.c2008248926@nixpkgs.nixlore.dev>
In-Reply-To: <278334@nixpkgs.nixlore.dev>
References: <278334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278334#issuecomment-2008248926
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jfc is it totally deranged how this is meant to be tested
https://github.com/pillowtrucker/computer-nixos/commit/4afe14d1aa039470cbed45b37f6128f4ace72650 I /think/ I figured out how to overlay this, because naturally the normal ruby = coolpackages.ruby didn't work. It's building now and I'll let you know in the morning if it worked, because it is the last 500+ packages that I have to rebuild to enable contentAddressedByDefault, but probably yes, since it didn't immediately implode.
