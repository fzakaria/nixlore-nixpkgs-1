From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: look for files in `targetOffset`
Date: Mon, 20 Nov 2023 18:41:49 +0000
Message-ID: <267550.c1819612450@nixpkgs.nixlore.dev>
In-Reply-To: <267550@nixpkgs.nixlore.dev>
References: <267550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267550#issuecomment-1819612450
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rougly went through `vala` in `nativeBuildInputs` but I expect there won't be many breakages because people but the libs in both `nativeBuildInputs` and `buildInputs`
