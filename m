From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: 7.1.1-45 -> 7.1.1-46
Date: Thu, 27 Mar 2025 07:46:40 +0000
Message-ID: <391269.c2757037125@nixpkgs.nixlore.dev>
In-Reply-To: <391269@nixpkgs.nixlore.dev>
References: <391269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391269#issuecomment-2757037125
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.mister-muffin.de/josch/img2pdf/issues/178
Seems the problem exists on fedora and debian too. Apparently this is triggered by (lack of?) `--enable-hdri` on IM build? Not sure whether previous versions of IM had different defaults maybe, need to investigate. But this workaround seems fine for now.
