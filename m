From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emocli: init at 1.0.0
Date: Fri, 24 Nov 2023 15:57:48 +0000
Message-ID: <266900.c1825854765@nixpkgs.nixlore.dev>
In-Reply-To: <266900@nixpkgs.nixlore.dev>
References: <266900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266900#issuecomment-1825854765
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed a few things:
- rely on libc from the stdenv instead of explicitly statically linking musl.
- write `env.EMOCLI_DATAFILE` instead, for compatibility with structuredAttrs
