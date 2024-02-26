From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: Fix build failures on Darwin
Date: Mon, 26 Feb 2024 20:38:30 +0000
Message-ID: <286572.c1965225672@nixpkgs.nixlore.dev>
In-Reply-To: <286572@nixpkgs.nixlore.dev>
References: <286572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286572#issuecomment-1965225672
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively we can update jekyll (#291645) or silence clang errors (#291645).

Edit: FWIW, I think this still a useful to have in case you're building from source (e.g. cross-compilation) and don't want to compile the entire Ruby interpreter just to build this lightweight package. It just needs to be disabled by default.
