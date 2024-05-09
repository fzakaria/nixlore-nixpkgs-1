From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: fix darwin build and make cross-compilation work
Date: Thu, 09 May 2024 19:12:47 +0000
Message-ID: <310386.c2103262807@nixpkgs.nixlore.dev>
In-Reply-To: <310386@nixpkgs.nixlore.dev>
References: <310386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310386#issuecomment-2103262807
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(ofborg failures on darwin are because the nixos test is in `passthru.tests` and [~~the person who said they would fix that hasn't yet oops~~](https://github.com/NixOS/nixpkgs/issues/294725#issuecomment-2000312026))
