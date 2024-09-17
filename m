From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: use finalAttrs.finalPackage in testers.testVersion
Date: Tue, 17 Sep 2024 12:26:56 +0000
Message-ID: <342431.c2355595689@nixpkgs.nixlore.dev>
In-Reply-To: <342431@nixpkgs.nixlore.dev>
References: <342431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342431#issuecomment-2355595689
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder how we can handle cases like these where we have to use this `rec`ursive technique.

I imagine `let finalPackage = mkDerivation ...; in finalPackage` is an approach, but i believe adding supporting for `finalAttrs` in all the other builders is way more fruitful endeavor
