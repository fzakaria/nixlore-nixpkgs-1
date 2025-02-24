From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: drop useless `user` and `group` option
Date: Mon, 24 Feb 2025 20:28:29 +0000
Message-ID: <384844.c2679571606@nixpkgs.nixlore.dev>
In-Reply-To: <384844@nixpkgs.nixlore.dev>
References: <384844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384844#issuecomment-2679571606
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of removing them, what if we add another option, like "dynamicUser" (or even a wider "sandboxed") and not allow (asserting) both options to be used together?

Is there any actual usecase for _not_ using `DynamicUser=true` with conduwuit?
Because I cannot think of any (prominent) precedent in nixpkgs for this pattern.
