From: "thtrf" <thtrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basilk: init at 0.2.0
Date: Sat, 23 Nov 2024 08:54:51 +0000
Message-ID: <350812.c2495405822@nixpkgs.nixlore.dev>
In-Reply-To: <350812@nixpkgs.nixlore.dev>
References: <350812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350812#issuecomment-2495405822
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I unresolved the above two request changes by @genga898 before because they were not resolved. Do you have any questions or objections to these two changes?

I prefer to use `with lib` because it avoids the need to explicitly reference `lib.` in multiple places.
