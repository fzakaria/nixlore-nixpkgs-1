From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Wed, 14 May 2025 05:28:25 +0000
Message-ID: <401159.c2878721442@nixpkgs.nixlore.dev>
In-Reply-To: <401159@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#issuecomment-2878721442
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One concern I have with the distinction between core packages and non-core packages is that it's difficult to notice if a core package changed into a non-core one, potentially like the one discussed above (`cosmic-workspaces-epoch`). Is there any way to check for this other than re-doing testing by emptying the core packages list and adding them back one by one until tests don't fail? It seems really tedious otherwise.

Ideally, this should remain static and once we have the core packages defined, we shouldn't need to update the list unless there is breakage.
