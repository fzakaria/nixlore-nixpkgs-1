From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove unused clang from build closure
Date: Mon, 02 Dec 2024 02:54:49 +0000
Message-ID: <360711.r2471658027@nixpkgs.nixlore.dev>
In-Reply-To: <360711@nixpkgs.nixlore.dev>
References: <360711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360711#pullrequestreview-2471658027
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

yeah all of these use `bindgenHook` which seems to serve only to add clang. so clang as an additonal explicit dep is unnecessary. we aren't actually depending directly on clang, just bindgen, so this makes sense semantically.

Reviewed-by: sodiboo <sodiboo@users.noreply.github.com>
