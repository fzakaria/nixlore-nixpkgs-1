From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metasploit: does not build on aarch64-darwin, x86_64-darwin
Date: Sat, 22 Jun 2024 09:20:16 +0000
Message-ID: <321687.c2183957379@nixpkgs.nixlore.dev>
In-Reply-To: <321687@nixpkgs.nixlore.dev>
References: <321687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321687#issuecomment-2183957379
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sparklemotion/nokogiri/issues/3071#issuecomment-1868584945

Looks like Nokogiri can't compile its native code because of our outdated `libxml2`.

It might start working again after #319982 is in.
