From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add ypbind-mt package
Date: Thu, 08 Aug 2024 01:10:40 +0000
Message-ID: <333099.c2274694372@nixpkgs.nixlore.dev>
In-Reply-To: <333099@nixpkgs.nixlore.dev>
References: <333099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333099#issuecomment-2274694372
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not find a way to prevent xmllint from trying to access the network.

Roughly speaking, XMLLINT requires some files (in a XSLT format) so that it knows what to do - think on it as providing a map with instructions to a human person.
If those files/maps are not locally present, then xmllint tries to download them (like a person opening the Maps applet).

Then you need to provide these XSLT files somehow. Usually Nixpkgs provides them already.
