From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File collision: $out/LICENSE.txt of graalvm-ce and visualvm
Date: Wed, 02 Oct 2024 22:11:11 +0000
Message-ID: <345907.c2389777997@nixpkgs.nixlore.dev>
In-Reply-To: <345907@nixpkgs.nixlore.dev>
References: <345907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345907#issuecomment-2389777997
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

both of these really should have their licenses moved to somewhere in $out/share, or honestly, why are they there at all? isnt it usually enough that the license is marked in the derivation itself?
