From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sratom: 0.6.14 -> 0.6.16
Date: Fri, 17 Nov 2023 09:58:30 +0000
Message-ID: <263860.c1816069536@nixpkgs.nixlore.dev>
In-Reply-To: <263860@nixpkgs.nixlore.dev>
References: <263860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263860#issuecomment-1816069536
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, that was probably an effect of implicit int declaration warnings turned to errors on `clang-16+`. `zix` will need to adapt upstream. I'll have a look.
