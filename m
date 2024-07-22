From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: fix requires typescript
Date: Mon, 22 Jul 2024 06:25:48 +0000
Message-ID: <329074.c2242182335@nixpkgs.nixlore.dev>
In-Reply-To: <329074@nixpkgs.nixlore.dev>
References: <329074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329074#issuecomment-2242182335
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the symlink wasn't removed by accident. We tested it and it seems like if you have typescript in your dev dependencies in your package json it should work. But I'll test it again.
