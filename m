From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] envision: autopatchelf after build
Date: Fri, 06 Sep 2024 17:03:06 +0000
Message-ID: <337340.c2334474458@nixpkgs.nixlore.dev>
In-Reply-To: <337340@nixpkgs.nixlore.dev>
References: <337340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337340#issuecomment-2334474458
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm aware `autopatchelfHook` exists, but it doesn't actually expose the `autopatchelf` binary.

Maybe expose it in the `passthru` of `autoPatchelfHook` if its maintainers are ok with that.

The old `autopatchelf` needs to be clearly labelled as `old-autopatchelf` to make sure no one uses it. (preferably it's not added to nixpkgs)
