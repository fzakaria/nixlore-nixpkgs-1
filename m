From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Disable failing doCheck on aarch64-darwin
Date: Sat, 25 Oct 2025 21:16:42 +0000
Message-ID: <359214.c3447774086@nixpkgs.nixlore.dev>
In-Reply-To: <359214@nixpkgs.nixlore.dev>
References: <359214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359214#issuecomment-3447774086
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe worth checking where `HOME` points to within the `checkPhase`? This is a complete guess but maybe something in the darwin sdk hook generates a `~/.CFUserTextEncoding`.
