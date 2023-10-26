From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8cpp: 3.2.5 -> 4.0.0
Date: Thu, 26 Oct 2023 17:42:00 +0000
Message-ID: <263195.c1781559659@nixpkgs.nixlore.dev>
In-Reply-To: <263195@nixpkgs.nixlore.dev>
References: <263195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263195#issuecomment-1781559659
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And on top of it it also slightly moved the headers position: `include/utf8cpp/utf8` -> `include/utf8`. That breaks non-cmake users that hardcoded the path.
