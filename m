From: "clementpoiret" <clementpoiret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghostty: slowdowns with kernel 6.15.4
Date: Fri, 04 Jul 2025 07:42:39 +0000
Message-ID: <421442.c3034854770@nixpkgs.nixlore.dev>
In-Reply-To: <421442@nixpkgs.nixlore.dev>
References: <421442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421442#issuecomment-3034854770
X-GitHub-Login: clementpoiret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest ghostty has a fix to avoid forcing epoll, one can either use the latest flake or the `tip` release
