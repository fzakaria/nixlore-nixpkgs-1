From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: fix typo in darwin build steps
Date: Wed, 20 Nov 2024 20:52:06 +0000
Message-ID: <348045.c2489520360@nixpkgs.nixlore.dev>
In-Reply-To: <348045@nixpkgs.nixlore.dev>
References: <348045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348045#issuecomment-2489520360
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh good, I’m off the hook then :)

Did it build before the Qt 6.8 update? It’d be good to see the `.prl` file on a Nixpkgs commit from before it broke (as close to that point as possible), and from after. Alternatively, if it’s not something obvious like 6.8 or the SDK rework, we might be able to bisect the commit that caused it. I can investigate what’s going on with the `.prl` files, but it would be good to have a lead of some kind first.
