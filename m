From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hashable-1.4.5.0 will break build purity of Haskell packages
Date: Thu, 17 Oct 2024 21:41:58 +0000
Message-ID: <318321.c2420654088@nixpkgs.nixlore.dev>
In-Reply-To: <318321@nixpkgs.nixlore.dev>
References: <318321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318321#issuecomment-2420654088
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is correct. Also it does seem unlikely we'll end up with 1.4.5.0 in an LTS snapshot. Current LTS seems to be sticking to 1.4.4.0 for some reason and Nightly is already using 1.4.7.0.
