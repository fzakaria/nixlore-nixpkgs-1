From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add mdDoc back in to provide proper warning; set explicit timeline for removal
Date: Mon, 15 Apr 2024 18:01:23 +0000
Message-ID: <304277.c2057506244@nixpkgs.nixlore.dev>
In-Reply-To: <304277@nixpkgs.nixlore.dev>
References: <304277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304277#issuecomment-2057506244
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done many `lib` reviews, but I can't remember ever interacting with `deprecated.nix`. We've been doing deprecations in their normal locations - right in the sublibrary where it always was.
I think we should get rid of `deprecated.nix`, in a separate PR, and avoid it here.
