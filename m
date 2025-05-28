From: "Cyclic4179" <Cyclic4179@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-manual: in document html links broken when reading local
Date: Wed, 28 May 2025 19:59:50 +0000
Message-ID: <388528.c2917465768@nixpkgs.nixlore.dev>
In-Reply-To: <388528@nixpkgs.nixlore.dev>
References: <388528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388528#issuecomment-2917465768
X-GitHub-Login: Cyclic4179
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One (temporary) solution would be to just replace all hrefs.
(eg like this: `sed -i 's/href="index.html#/href="manual.html#/g' "$dest/manual.html"`
