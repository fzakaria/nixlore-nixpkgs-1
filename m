From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a crate that contains dangling symlinks fails
Date: Mon, 03 Feb 2025 11:31:09 +0000
Message-ID: <376590.c2630687171@nixpkgs.nixlore.dev>
In-Reply-To: <376590@nixpkgs.nixlore.dev>
References: <376590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2630687171
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked at what happens with `cargo vendor` itself: it resolves symlinks when vendoring and also seems to remove dangling symlinks. I'll try to find it in the upstream code.
