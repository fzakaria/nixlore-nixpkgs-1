From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.yanc: drop
Date: Fri, 26 Jul 2024 13:48:17 +0000
Message-ID: <329978.r2201888760@nixpkgs.nixlore.dev>
In-Reply-To: <329978@nixpkgs.nixlore.dev>
References: <329978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329978#pullrequestreview-2201888760
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a post‐processor for nose output. It doesn’t make any sense to try and fix it in the process of removing nose. Instead, it should be removed.

The only reverse dependency in‐tree is `python3Packages.preggy`. It looks like it should work fine with a simple `pytestCheckHook` instead.
