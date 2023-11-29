From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] python311Packages.pyregion: 2.1.1 -> 2.2.0; fix darwin build
Date: Wed, 29 Nov 2023 09:59:25 +0000
Message-ID: <270511.c1831575699@nixpkgs.nixlore.dev>
In-Reply-To: <270511@nixpkgs.nixlore.dev>
References: <270511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270511#issuecomment-1831575699
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand correctly this has a dependency on #270883, right?

they are independent but most consumers use both packages, so to fix all the consumers, both commits are needed.
