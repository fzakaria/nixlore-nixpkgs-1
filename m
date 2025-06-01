From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Sun, 01 Jun 2025 15:59:16 +0000
Message-ID: <403417.c2927457504@nixpkgs.nixlore.dev>
In-Reply-To: <403417@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#issuecomment-2927457504
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/7a550016fe7a24fab5f38cacc2ad7ffc4d93f083.patch

`=E2=80=AE` is a right-to-left override, so the name is reversed after that. If this is language design, we should respect it, but it seems that there is no other function here except to cause trouble for other programs 😅
