From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 1.23.2 -> 1.24.0
Date: Sat, 09 Nov 2024 16:07:26 +0000
Message-ID: <354635.c2466269820@nixpkgs.nixlore.dev>
In-Reply-To: <354635@nixpkgs.nixlore.dev>
References: <354635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354635#issuecomment-2466269820
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I understand the code correctly, that the python derivation depends on the binary library derivation and also executes the configure script in the sources again but does not build the binary library again?

Yes. The configure script at least sets the version, i.e. replaces `@version@`, while turning `setup.py.in` into `setup.py`. I could do that manually instead but I don't think there's a lot of harm in running the script.
