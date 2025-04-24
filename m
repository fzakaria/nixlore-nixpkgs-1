From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo7: 7.1.1 -> 7.2
Date: Thu, 24 Apr 2025 11:23:24 +0000
Message-ID: <368000.c2827258110@nixpkgs.nixlore.dev>
In-Reply-To: <368000@nixpkgs.nixlore.dev>
References: <368000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368000#issuecomment-2827258110
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just finished building to it again. Adding `checkInputs = [ glibcLocales ];` does seem to fix it. Now just checking whether that's the right fix on all platforms or just glibc.
