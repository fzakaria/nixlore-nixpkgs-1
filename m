From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum: add fof extensions
Date: Wed, 28 Aug 2024 07:27:35 +0000
Message-ID: <336044.c2314529675@nixpkgs.nixlore.dev>
In-Reply-To: <336044@nixpkgs.nixlore.dev>
References: <336044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336044#issuecomment-2314529675
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I agree with your points about the potential drawbacks of including specific extensions by default. You've raised valid concerns about maintainability and flexibility for different Flarum installations.

Given these considerations, I'll keep this change local for now and not pursue upstreaming it. I hope we can find a more flexible solution for managing Flarum extensions in `nixpkgs` in the future, perhaps through improvements to `buildComposerProject2` or a new approach.

I appreciate your inputs. Will close this PR now.
