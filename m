From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pari: 2.15.5 -> 2.17.1
Date: Tue, 22 Oct 2024 17:26:49 +0000
Message-ID: <348442.c2429854424@nixpkgs.nixlore.dev>
In-Reply-To: <348442@nixpkgs.nixlore.dev>
References: <348442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348442#issuecomment-2429854424
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to apply:
* https://pari.math.u-bordeaux.fr/cgi-bin/sgitweb.cgi?p=pari.git;a=commitdiff_plain;h=9086c5ce165bdff6ac0e63b641279f6d9e44f4a7;hp=0f8eae73e3eb1c11ebcc53f1339fa10d1a49cce0  
* (probably) https://pari.math.u-bordeaux.fr/cgi-bin/sgitweb.cgi?p=pari.git;a=commitdiff_plain;h=0f8eae73e3eb1c11ebcc53f1339fa10d1a49cce0;hp=48183971c84694502f1c948977e46049322097be

as well as patch cypari2 with https://github.com/sagemath/cypari2/pull/165 and https://github.com/sagemath/cypari2/pull/166. Will do that if PARI 2.17.1 doesn't get released very soon. See also https://github.com/sagemath/sage/pull/38749.
