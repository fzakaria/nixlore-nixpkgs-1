From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix build for non x86_64 hostPlatforms
Date: Sun, 24 Nov 2024 02:45:34 +0000
Message-ID: <358590.r2456561027@nixpkgs.nixlore.dev>
In-Reply-To: <358590@nixpkgs.nixlore.dev>
References: <358590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358590#pullrequestreview-2456561027
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this!

(FWIW, I‘m working on unpinning a bunch of packages that are unnecessarily pinned to an older Boost, to try and reduce the amount of GCC 14‐related patching we have to do for issues like https://github.com/NixOS/nixpkgs/pull/356812#issuecomment-2493824995. It’s going very well so far.)
