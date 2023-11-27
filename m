From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro: fix meta.license attribute
Date: Mon, 27 Nov 2023 22:02:50 +0000
Message-ID: <270411.c1828694539@nixpkgs.nixlore.dev>
In-Reply-To: <270411@nixpkgs.nixlore.dev>
References: <270411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270411#issuecomment-1828694539
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are all these cores under the same license? If so, I think it would be a good idea to introduce a new license in `lib/licenses.nix` for this and reference that instead. What do you think?

They're not. Some of them are MAME license based, others are inspired, others are complete different.
