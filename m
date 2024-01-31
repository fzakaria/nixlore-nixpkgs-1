From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openai-triton crashes trying to use `ldconfig -p`
Date: Wed, 31 Jan 2024 17:57:31 +0000
Message-ID: <285307.c1919622462@nixpkgs.nixlore.dev>
In-Reply-To: <285307@nixpkgs.nixlore.dev>
References: <285307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285307#issuecomment-1919622462
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we may be able to shortcut the whole thing by landing https://github.com/NixOS/nixpkgs/pull/285249 (currently a draft) which presumably won't require this patching
