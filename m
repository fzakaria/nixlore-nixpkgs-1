From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] image/repart: repart.imageFile(BaseName) -> image.baseName, image.extension
Date: Wed, 14 May 2025 07:09:32 +0000
Message-ID: <401872.c2878968914@nixpkgs.nixlore.dev>
In-Reply-To: <401872@nixpkgs.nixlore.dev>
References: <401872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401872#issuecomment-2878968914
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's with all the added indentation in the options' descriptions and examples? It makes docs look like this

Thanks for the report! Hadn't check docs output tbh, but just trusted what nixfmt would output me. Will open a PR to revert the whitespace stuff again in the next hour
