From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quarto cant compile typst document, because unexpected version is used
Date: Wed, 19 Jun 2024 14:31:26 +0000
Message-ID: <321006.c2178863095@nixpkgs.nixlore.dev>
In-Reply-To: <321006@nixpkgs.nixlore.dev>
References: <321006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321006#issuecomment-2178863095
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, for stable channels this isn't a big issue because breaking changes are not backported. So if we have a stable channel with Quarto and Typst working, it should stay that way. 24.05 was released recently, so it's bad timing, unfortunately.

It's technically possible to make a quarto-compatible typst package, but I'm not sure what this would mean security-wise to maintain an older version of typst. Typst is not stable yet, so I guess people should expect it?
