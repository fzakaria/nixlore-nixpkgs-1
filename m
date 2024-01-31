From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: prevent runtime references via __FILE__ but in a reversible manner
Date: Wed, 31 Jan 2024 11:49:41 +0000
Message-ID: <279455.c1918952122@nixpkgs.nixlore.dev>
In-Reply-To: <279455@nixpkgs.nixlore.dev>
References: <279455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279455#issuecomment-1918952122
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs`' `gcovr` would probably need to apply the same reversion mechanism to resolve back to filenames (or optionally it could be fixed to not crash on non-existent files by producing limited coverage details only for resolved sources).
