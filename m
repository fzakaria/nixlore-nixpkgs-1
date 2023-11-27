From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro: fix meta.license attribute
Date: Mon, 27 Nov 2023 22:01:20 +0000
Message-ID: <270411.c1828692631@nixpkgs.nixlore.dev>
In-Reply-To: <270411@nixpkgs.nixlore.dev>
References: <270411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270411#issuecomment-1828692631
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are all these cores under the same license? If so, I think it would be a good idea to introduce a new license in `lib/licenses.nix` for this and reference that instead. What do you think?
