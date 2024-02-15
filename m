From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Thu, 15 Feb 2024 16:56:36 +0000
Message-ID: <288895.r1883327084@nixpkgs.nixlore.dev>
In-Reply-To: <288895@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#pullrequestreview-1883327084
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The precompiled binaries don't run and need to be `patchelf`'d to set the correct linker path and rpath.
