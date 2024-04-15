From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add mdDoc back in to provide proper warning; set explicit timeline for removal
Date: Mon, 15 Apr 2024 16:15:52 +0000
Message-ID: <304277.c2057235861@nixpkgs.nixlore.dev>
In-Reply-To: <304277@nixpkgs.nixlore.dev>
References: <304277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304277#issuecomment-2057235861
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair.
I checked for out-of-tree usages, and maybe moving to `deprecated.nix` is not a huge issue, since it seems like almost no one is using `lib.options.mdDoc` anyway:

https://github.com/search?q=lang%3Anix+%22lib.options.mdDoc%22&type=code
https://github.com/search?q=lang%3Anix+%22%28lib.options%29%22+%22mdDoc%22&type=code
