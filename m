From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scx.full: 1.0.8 -> 1.0.9
Date: Wed, 12 Feb 2025 10:56:48 +0000
Message-ID: <381138.c2653368487@nixpkgs.nixlore.dev>
In-Reply-To: <381138@nixpkgs.nixlore.dev>
References: <381138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381138#issuecomment-2653368487
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not offer full `aarch64-linux` support guarantee and its repo CI only tests `x86_64-linux` builds. Only in few releases, aarch64-linux builds properly where on others it doesn't.
I am hesitant on marking it `broken` as if it builds this release, it could be broken in the next one.

(I am happy to change that if fellow maintainers think Hydra should not be retrying failed builds for this at all, saving resources)
