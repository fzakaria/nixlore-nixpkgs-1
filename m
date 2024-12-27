From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arpack: use openblas on darwin; fix build; enable eigen
Date: Fri, 27 Dec 2024 22:51:51 +0000
Message-ID: <367594.c2564077162@nixpkgs.nixlore.dev>
In-Reply-To: <367594@nixpkgs.nixlore.dev>
References: <367594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367594#issuecomment-2564077162
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure. (Is Accelerate.framework not handling single precision a known thing and definitely not something we’re holding wrong somehow?)

- was also fixed here: https://github.com/NixOS/nixpkgs/pull/367110
- upstream issue https://github.com/xiaoyeli/superlu/issues/155

https://github.com/Homebrew/homebrew-core/blob/master/Formula/a/arpack.rb is also using openblas tho they don't seem to be enabling the feature which caused tests to segfault.
