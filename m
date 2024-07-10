From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pcsx2: rework
Date: Wed, 10 Jul 2024 14:11:00 +0000
Message-ID: <325562.c2220621711@nixpkgs.nixlore.dev>
In-Reply-To: <325562@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562#issuecomment-2220621711
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm **very** much for the idea to:

`pcsx2 = if stdenv.isDarwin then pcsx2-bin else pcsx2-src;`

I think this reflects the state of things very well 👌 and look forward to the necessary changes for this in this PR 🙂 

> In Nixpkgs we prefer source-based.

That makes sense, after all reproducibility is an important aspect of Nix and nixpkgs.

Thanks for the explanation of green aliases, that's helpful to know.
