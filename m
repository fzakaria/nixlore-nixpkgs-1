From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Thu, 05 Jun 2025 22:37:45 +0000
Message-ID: <413831.c2946645272@nixpkgs.nixlore.dev>
In-Reply-To: <413831@nixpkgs.nixlore.dev>
References: <413831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413831#issuecomment-2946645272
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that cuda packages are not cached on cache.nixos.org, and because of that, the build of vllm takes very long time, around 2 hours for me on threadripper CPU.
