From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.17.1 -> 0.20.2; refactor
Date: Thu, 19 Jun 2025 12:22:25 +0000
Message-ID: <417968.c2987907785@nixpkgs.nixlore.dev>
In-Reply-To: <417968@nixpkgs.nixlore.dev>
References: <417968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417968#issuecomment-2987907785
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dtomvan To clarify, the package has two separate individuals as maintainers, as specified in the `meta.maintainers` list. Also see this comment on the init PR: [#412863 (comment)](https://github.com/NixOS/nixpkgs/pull/412863#issuecomment-2928051407)

@cybardev Sorry I think I forgot about that comment. I was interacting with you the entire time so I assumed you were the initial and only maintainer for the package...

Also github tells me that QuiNzX is a contributor to nixpkgs, not a member of NixOS... so I assumed CI was wrong for putting that label...

I agree with your suggestions, but I think a comment about `RUSTC_BOOTSTRAP` would be important because when upstream moves to stable rust this needs to be actioned upon...
