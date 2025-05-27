From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 27 May 2025 18:41:44 +0000
Message-ID: <410912.c2913568374@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#issuecomment-2913568374
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think you can create users in a build sandbox, but maybe there's some env var, flag or config you can use to tell doveconf to use the builder's user instead?

according to `man doveconf` there's no mechanism like that, and I also can't immediately see anything like that in the source

I'm also in favor of running tests & writing config files at eval time rather than runtime, but doveconf doesn't seem like the best tool to do that unfortunately... and setting up a user account just for a config test is a bit much imo
