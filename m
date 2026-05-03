From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package: go-neb: it's been discontinued
Date: Sun, 03 May 2026 19:19:05 +0000
Message-ID: <342663.c4366958166@nixpkgs.nixlore.dev>
In-Reply-To: <342663@nixpkgs.nixlore.dev>
References: <342663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342663#issuecomment-4366958166
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its packaged and there is a module: https://search.nixos.org/options?channel=25.11&query=matrix-alertmanager

I decided to go for a different solution because of different requirements, but it worked fine until this removal commit for me:

https://code.maralorn.de/maralorn/config/commit/0089fca6a7cf99cb7f4b786a3ffe20cab15d221e
