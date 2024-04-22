From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-mkdocs-simple-hooks
Date: Mon, 22 Apr 2024 10:19:52 +0000
Message-ID: <305962.c2069024859@nixpkgs.nixlore.dev>
In-Reply-To: <305962@nixpkgs.nixlore.dev>
References: <305962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305962#issuecomment-2069024859
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we can just remove this package? It's only required by ntfy-sh currently, which [doesn't use it anymore since 2.9.0](https://github.com/binwiederhier/ntfy/releases/tag/v2.9.0). Also, according to those release notes, hooks are a native part of mkdocs since 1.4, so I want to propose to just remove this.
