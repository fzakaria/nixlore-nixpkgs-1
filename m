From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create vcpkg builder
Date: Mon, 29 Jul 2024 13:33:10 +0000
Message-ID: <330859.c2255964358@nixpkgs.nixlore.dev>
In-Reply-To: <330859@nixpkgs.nixlore.dev>
References: <330859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330859#issuecomment-2255964358
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @h7x4 sadly my only "insider knowledge" I have is the few comments I got from their lead developer, and the few conversations I participated in their repo.

> For projects that have a manifest, I guess we could try building derivations from libraries packaged by vcpkg using vcpkg ports, then making cmake aware of the install prefix. I don't think this patch impede with this future. On the contrary, I think it's gonna help.

> We could also try to follow what cargo does. I'm not exactly sure how it works, but I'm sure there's a way to make it just as convenient.

_Originally posted by @gracicot in https://github.com/NixOS/nixpkgs/issues/329939#issuecomment-2254306724_
