From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Wed, 10 Apr 2024 12:20:11 +0000
Message-ID: <288644.c2047398284@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-2047398284
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I see request for hipblaslt added in https://github.com/NixOS/nixpkgs/issues/197885. Should we aim to release this without zluda_blaslt for now and patch it in once it's available?

If some non-trivial part of zluda is usable without hipblaslt we should release it. We can update update the comment with a link to the issue(s)
