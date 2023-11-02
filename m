From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.daemons: Only mark broken on ghc < 9.6
Date: Thu, 02 Nov 2023 09:28:13 +0000
Message-ID: <264934.c1790367469@nixpkgs.nixlore.dev>
In-Reply-To: <264934@nixpkgs.nixlore.dev>
References: <264934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264934#issuecomment-1790367469
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest a different solution. Let us pin daemons to the last version which works on ghc 9.4. I use daemons on ghc 9.4, have a local override to fix my setup and was planning to upstream it to nixpkgs. If people really require newest daemons on ghc 9.6 we can provide that with an override.
