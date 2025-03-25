From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: fix build for musl
Date: Tue, 25 Mar 2025 11:26:44 +0000
Message-ID: <393037.c2750947174@nixpkgs.nixlore.dev>
In-Reply-To: <393037@nixpkgs.nixlore.dev>
References: <393037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393037#issuecomment-2750947174
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. Hopefully, this will still apply with #390268

Pretty sure it will. I just missed out on getting it into 1.26.0. (My other musl fix submitted just before did make it — that was a fix for a regression introduced after 1.24 so we don't need to worry about it.)
