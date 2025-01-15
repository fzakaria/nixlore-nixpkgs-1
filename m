From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typst: datetime.today() always return 1980-01-01
Date: Wed, 15 Jan 2025 20:59:43 +0000
Message-ID: <374125.c2593923323@nixpkgs.nixlore.dev>
In-Reply-To: <374125@nixpkgs.nixlore.dev>
References: <374125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374125#issuecomment-2593923323
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `typst` respects `SOURCE_DATE_EPOCH`

Indeed: https://github.com/typst/typst/blob/0a374d238016c0101d11cbc3f4bc621f3895ad36/crates/typst-cli/src/args.rs?plain=1#L306.

> You can unset it

`unset SOURCE_DATE_EPOCH; typst c file.typ`?
