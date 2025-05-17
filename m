From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: qt6.qtdeclarative
Date: Sat, 17 May 2025 12:49:13 +0000
Message-ID: <384761.c2888369412@nixpkgs.nixlore.dev>
In-Reply-To: <384761@nixpkgs.nixlore.dev>
References: <384761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384761#issuecomment-2888369412
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://reproducible.nixos.org/diffoscope/qtdeclarative-2ff53fe/c3e79e23a3b99f36e6b624893747a67256d14f175014e52ccee0fa72fde46af6.html quite a few symbols seem present in one build but not the other. Hard to see a pattern, but it looks like perhaps it's some symbols related to a javascript engine?
