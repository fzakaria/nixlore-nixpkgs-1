From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: piped
Date: Thu, 19 Dec 2024 10:19:41 +0000
Message-ID: <270008.c2553334649@nixpkgs.nixlore.dev>
In-Reply-To: <270008@nixpkgs.nixlore.dev>
References: <270008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270008#issuecomment-2553334649
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please always mention why you close issues. I assume it's due to #354259 which was never linked here.
> 
> That PR however does not do anything useful. It's just the front-end which ...doesn't do anything. It's just website assets.
> 
> I wonder why it was merged at all? cc @thiagokokada
> 
> We need the whole thing for it to be of any use.

Without entering in another discussion of policies inside nixpkgs, I generally assume if someone is packaging something in nixpkgs, they found it useful in their current state.

@lucasew considering that #354259 is just the frontend, why it is useful?

Anyway, just saw your PR @Atemu, I think you can just rebase it accordingly to the #354259 changes (like rename `piped-frontend` to `piped`, but keep your changes).
