From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/scripts/sha-to-sri: accept directories as arguments, document, minor fixes
Date: Fri, 13 Sep 2024 10:23:01 +0000
Message-ID: <341551.c2348594067@nixpkgs.nixlore.dev>
In-Reply-To: <341551@nixpkgs.nixlore.dev>
References: <341551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341551#issuecomment-2348594067
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I realised after suggesting using it [in #340974], that `sha-to-sri.py` wasn't documented and required wrapping in `find` or `xargs` to do (sub)treewide rewrites.

That's now fixed, and should hopefully enable us to move to the “modern” hash convention faster.

[in #340974]: https://github.com/NixOS/nixpkgs/pull/340974#issuecomment-2348225720
