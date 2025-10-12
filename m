From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Sun, 12 Oct 2025 15:13:23 +0000
Message-ID: <313013.c3394651823@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-3394651823
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we wouldn't even need it to compile. 2ship2harkinian can be built alone and searches/extracts the rom at runtime. But it seems the current recomp build process needs the rom to build the project. Probably best to check with upstream.
