From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/interoperability: new chapter and section on CycloneDX
Date: Sun, 02 Jun 2024 14:21:40 +0000
Message-ID: <316626.c2143875358@nixpkgs.nixlore.dev>
In-Reply-To: <316626@nixpkgs.nixlore.dev>
References: <316626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316626#issuecomment-2143875358
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk the text is good because I copied most of it from the Nix manual.

I was thinking the property names should follow [Store object info JSON format](https://nix.dev/manual/nix/2.22/protocols/json/store-object-info) as close as possible but the `nix:narinfo` names are already used by Genealogos, so I left them as is.

@drupol the `cycloneds.md` name was a typo, that has been fixed.
