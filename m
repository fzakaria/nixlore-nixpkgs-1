From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: handle `*Phases` variables `__structuredAttrs`-agnostically
Date: Thu, 31 Oct 2024 23:05:39 +0000
Message-ID: <339117.c2450995558@nixpkgs.nixlore.dev>
In-Reply-To: <339117@nixpkgs.nixlore.dev>
References: <339117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339117#issuecomment-2450995558
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might have caused https://github.com/NixOS/nixpkgs/pull/351010 `"${mingw-patch}/*.patch"` to break
