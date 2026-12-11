From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: 0.44.0 -> 0.46.0
Date: Fri, 11 Dec 2026 17:10:18 +0000
Message-ID: <600301.c7628331201@nixpkgs.nixlore.dev>
In-Reply-To: <600301@nixpkgs.nixlore.dev>
References: <600301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600301#issuecomment-7628331201
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing test calls `ps` on Darwin only, I'll see if I can get it to pass without disabling it.
