From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmospwd: Fix static compilation
Date: Sat, 18 Nov 2023 23:38:42 +0000
Message-ID: <268220.c1817678326@nixpkgs.nixlore.dev>
In-Reply-To: <268220@nixpkgs.nixlore.dev>
References: <268220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268220#issuecomment-1817678326
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should it be `platforms = [ "x86_64-linux" ];` or rather `platforms = platforms.x86;`? It should compile on darwin, fresbsd and windows as well
