From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: allow building on all platforms
Date: Sat, 04 May 2024 14:16:07 +0000
Message-ID: <308994.c2094217778@nixpkgs.nixlore.dev>
In-Reply-To: <308994@nixpkgs.nixlore.dev>
References: <308994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308994#issuecomment-2094217778
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the hook should be available on all `hostPlatform`, it should be nop for non-elf `targetPlatform`.
