From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Thu, 05 Dec 2024 19:09:16 +0000
Message-ID: <326335.c2521197344@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-2521197344
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - [ ] space-station-14-launcher https://github.com/NixOS/nixpkgs/pull/361563

~~Hi, just wanted to note that https://github.com/NixOS/nixpkgs/pull/361563 isn't actually removing neither .NET 6 nor 7 from any packages, it just changes how they depend on it so that *temporarily* (and mistakenly) they don't get marked as insecure. However we should still actually remove any references from .NET 6 and 7 from any packages modified on it.~~

You can now ignore this, @corngood has updated the commit to actually remove the 6.0 reference as it wasn't actually needed.
