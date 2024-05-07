From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: quodlibet-full
Date: Tue, 07 May 2024 20:42:17 +0000
Message-ID: <309588.c2099273654@nixpkgs.nixlore.dev>
In-Reply-To: <309588@nixpkgs.nixlore.dev>
References: <309588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309588#issuecomment-2099273654
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to 676ca4e68f512dadba80fb87893ea6e1e4d3e116 (gdk-pixbuf: 2.42.10 -> 2.42.11), currently rebuilding with https://github.com/NixOS/nixpkgs/pull/308976 to see if that fixes this issue as well.
