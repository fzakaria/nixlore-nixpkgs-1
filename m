From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: FontAsset.cs and Liberation Sans Do Not Exist
Date: Thu, 05 Jun 2025 07:53:58 +0000
Message-ID: <412803.c2943134342@nixpkgs.nixlore.dev>
In-Reply-To: <412803@nixpkgs.nixlore.dev>
References: <412803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412803#issuecomment-2943134342
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, using `steam-run` does seem to fix it for me, but only if I use the one installed on my system, and not if I use comma to run it (`, steam-run`)... though maybe that's expected. This does imply some kind of issue with the FHSEnv, perhaps some dependency.
