From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunistring: 1.2 -> 1.3
Date: Wed, 11 Dec 2024 06:29:00 +0000
Message-ID: <349697.c2533746761@nixpkgs.nixlore.dev>
In-Reply-To: <349697@nixpkgs.nixlore.dev>
References: <349697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349697#issuecomment-2533746761
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it a build failure or runtime failure?

runtime failure. 1.3 added a check for macOS 14 libiconv bugs which fails and thus it doesn't link in or use libiconv
https://lists.gnu.org/archive/html/bug-gnulib/2024-05/msg00375.html
see also some discussion in the matrix macOS channel.
