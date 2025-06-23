From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorcode: fails to start bundled chromadb
Date: Mon, 23 Jun 2025 18:37:33 +0000
Message-ID: <415770.c2997561821@nixpkgs.nixlore.dev>
In-Reply-To: <415770@nixpkgs.nixlore.dev>
References: <415770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415770#issuecomment-2997561821
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I'm thinking we can fix this by wrapping the bin to start chromadb. ~~Starting it as a system service is out as this release of chromadb is obsolete.~~ Setting `PATH` in `postFixup` works to launch `chromadb`, but the `cli` module issue still exists. I'm stuck. Thoughts?

UPDATE: Got it!
