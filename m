From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Fri, 05 Sep 2025 16:41:42 +0000
Message-ID: <371556.c3259009790@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-3259009790
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

picking this up from @ruffsl branch, it seems we have a new error: `error: Package ‘libsoup-2.74.3’ ... is marked as insecure, refusing to evaluate.`

from trace it seems this is from buildInput, `webkitgtk-2.48.5+abi=4.0`

related discussion https://github.com/NixOS/nixpkgs/pull/430171
