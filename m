From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsv: enable all features, qsvlite: init
Date: Fri, 23 May 2025 14:39:34 +0000
Message-ID: <407590.c2904659499@nixpkgs.nixlore.dev>
In-Reply-To: <407590@nixpkgs.nixlore.dev>
References: <407590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407590#issuecomment-2904659499
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about output size change?

Upstream releases with `polars` feature enabled and binary size doesn't seem to be an issue for them: https://github.com/dathere/qsv/releases/tag/4.0.0
I'd rather download already compiled binary than download its sources and rustc and wait for it to compile.
It's actually unexpected that the main feature (IMO) is missing and I've spent some time trying to figure out why it doesn't work. This is just bad experience.
