From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] libgit2: drop all old versions
Date: Thu, 15 Feb 2024 20:54:36 +0000
Message-ID: <288149.c1947324456@nixpkgs.nixlore.dev>
In-Reply-To: <288149@nixpkgs.nixlore.dev>
References: <288149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288149#issuecomment-1947324456
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if this variable was passed by default in `buildRustPackage` unless you explicitly opt out (and similar for the corresponding with openssl and other `*-sys` crates). We can't really expect maintainers to know about this footgun and never forget to include them…
