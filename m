From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Thu, 26 Dec 2024 21:08:17 +0000
Message-ID: <368048.c2563101093@nixpkgs.nixlore.dev>
In-Reply-To: <368048@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#issuecomment-2563101093
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with @pluiedev; patching this many dependencies didn't sit right with me either. I already opened a PR on the upstream repo. If it doesn't get resolved within ~2 weeks, then we could use this as a temporary solution.

That's the way.

Maintaining packages that need patch updating at each bump and can't be patched with `substituteInPlace` and friends are a big pain in the butt to maintain later.

Electron packages in general are also more hacky to package than normal.
