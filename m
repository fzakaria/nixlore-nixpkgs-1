From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: enable Clang-based builds of jdk{11,17,19,20,21,22}
Date: Wed, 05 Jun 2024 09:10:13 +0000
Message-ID: <316300.c2149285366@nixpkgs.nixlore.dev>
In-Reply-To: <316300@nixpkgs.nixlore.dev>
References: <316300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316300#issuecomment-2149285366
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested 22 and 21, both worked.

I wouldn't spend time with 11, it's reaching EOL later this year (in October I believe). In fact, I personally would focus only on 21 and 22, and maybe 17 since it's a LTS version. But I'd not worry about the other versions, those are non-LTS and are becoming EOL soon. The only exception is jdk8, it will reach EOL in 2026, but I'd skip that one too, I think it's better to spend our resources on improving modern JDKs.
