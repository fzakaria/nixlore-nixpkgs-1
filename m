From: "henrispriet" <henrispriet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pdftowrite
Date: Mon, 27 Jan 2025 16:03:32 +0000
Message-ID: <377318.c2616163612@nixpkgs.nixlore.dev>
In-Reply-To: <377318@nixpkgs.nixlore.dev>
References: <377318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377318#issuecomment-2616163612
X-GitHub-Login: henrispriet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it was caused by https://gitlab.com/inkscape/inkscape/-/issues/4716 (see also #308577). `export SELF_CALL=xxx` as suggested there fixed it. Guess I'll `wrapProgram` it.
