From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: reenable OpenGL on darwin
Date: Fri, 23 May 2025 13:45:16 +0000
Message-ID: <409525.c2904478040@nixpkgs.nixlore.dev>
In-Reply-To: <409525@nixpkgs.nixlore.dev>
References: <409525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409525#issuecomment-2904478040
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh this is actually a really good argument for not using `null` here.

Though really it seems like `availableOn` should allow `null` on all platforms? After all, `buildInputs = [ null ];` should work invariant of platform. I’ll put up a PR proposing that but I guess it can’t make 25.05 at this point.
