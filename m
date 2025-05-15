From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftk: use minimal jre
Date: Thu, 15 May 2025 20:07:36 +0000
Message-ID: <407442.c2884938542@nixpkgs.nixlore.dev>
In-Reply-To: <407442@nixpkgs.nixlore.dev>
References: <407442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407442#issuecomment-2884938542
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, maybe it needs `pdftocairo` from `poppler-utils` in `$PATH`? Does adding `poppler-utils` help?
