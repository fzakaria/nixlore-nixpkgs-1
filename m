From: "Semnodime" <Semnodime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpexs: 18.4.1 -> 20.1.0
Date: Fri, 02 Aug 2024 00:31:23 +0000
Message-ID: <331554.c2264272989@nixpkgs.nixlore.dev>
In-Reply-To: <331554@nixpkgs.nixlore.dev>
References: <331554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331554#issuecomment-2264272989
X-GitHub-Login: Semnodime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a java application which does not rely on any external functionality AFAIK, so the nixpkg should not require any change besides the version increment and hash update.
TBH, I don't know how to test functionality of the nixpkg. Where can I read up on that? I just know how to run applications using `nix-env -iA nixos.jpexs` as instructed by https://search.nixos.org/packages.
