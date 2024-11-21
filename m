From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libselinux: fix build with swig 4.3.0
Date: Thu, 21 Nov 2024 16:53:41 +0000
Message-ID: <357628.c2491769444@nixpkgs.nixlore.dev>
In-Reply-To: <357628@nixpkgs.nixlore.dev>
References: <357628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357628#issuecomment-2491769444
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My existing https://github.com/NixOS/nixpkgs/pull/357297 is slightly better as it does not have the `fetchpatch2` issue with changing `index …` lines. (`?full_index=1` would make them equivalent.)
