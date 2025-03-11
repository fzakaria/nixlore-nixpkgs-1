From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frp: support multiple instances
Date: Tue, 11 Mar 2025 15:26:08 +0000
Message-ID: <386406.c2714758476@nixpkgs.nixlore.dev>
In-Reply-To: <386406@nixpkgs.nixlore.dev>
References: <386406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386406#issuecomment-2714758476
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the response. But my changes are compatible with the old config so it shouldn't be breaking changes. That's why the nixosTests can pass without modification.
> 
> It's just that the release note itself is not able to follow the renamed options.

Oh yeah, you're right. I forgot to check the `mkRenamedOptionModule` inside the code.
I went back through the commit logs of old release notes and found that if subsequent code renamed the option, they just simply dereference the Markdown. Check this commit: https://github.com/NixOS/nixpkgs/commit/f9df9508f4a35c71900bda319d00b6cbbc7ef909
