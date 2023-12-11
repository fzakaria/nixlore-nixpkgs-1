From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r2modman: update electron version
Date: Mon, 11 Dec 2023 04:11:01 +0000
Message-ID: <273455.c1849294939@nixpkgs.nixlore.dev>
In-Reply-To: <273455@nixpkgs.nixlore.dev>
References: <273455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273455#issuecomment-1849294939
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has the convention for mainProgram been changed to always set it?

I'm not sure on that one.  The [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#var-meta-mainProgram) doesn't specify either way.  I'm fine going either way: if it's redundant, we can safely drop it, but it's also almost nil maintenance overhead to set it AFAICT.
