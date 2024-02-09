From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.yara: fix segfaults
Date: Fri, 09 Feb 2024 15:46:12 +0000
Message-ID: <287499.c1936160136@nixpkgs.nixlore.dev>
In-Reply-To: <287499@nixpkgs.nixlore.dev>
References: <287499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287499#issuecomment-1936160136
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made this conditional so we can avoid having a broken xdg-utils for a whole staging cycle.
