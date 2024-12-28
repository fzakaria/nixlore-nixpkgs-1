From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hashable-1.4.5.0 will break build purity of Haskell packages
Date: Sat, 28 Dec 2024 12:34:21 +0000
Message-ID: <318321.c2564314765@nixpkgs.nixlore.dev>
In-Reply-To: <318321@nixpkgs.nixlore.dev>
References: <318321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318321#issuecomment-2564314765
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we are using 1.4.4.0, but will be jumping to 1.4.7.0 (which is already being used for GHC 9.10) when upgrading to LTS 23.
