From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apostrophe doesn't render LaTeX blocks in Preview
Date: Mon, 23 Sep 2024 02:30:48 +0000
Message-ID: <338968.c2367131946@nixpkgs.nixlore.dev>
In-Reply-To: <338968@nixpkgs.nixlore.dev>
References: <338968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338968#issuecomment-2367131946
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`inline_preview.py` is dead code. `latex_to_PNG.py` is dead code. The math rendering should be done by pandoc converting `$$` to `\(\)` and letting mathjax render.
