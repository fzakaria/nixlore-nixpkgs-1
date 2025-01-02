From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.gogol{,*}: unbreak
Date: Thu, 02 Jan 2025 10:05:43 +0000
Message-ID: <368578.c2567529288@nixpkgs.nixlore.dev>
In-Reply-To: <368578@nixpkgs.nixlore.dev>
References: <368578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368578#issuecomment-2567529288
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This override business is very unfortunate. 

Yes, agree 👍

(on the other hand it shows how powerful nix is. Certainly the patch was fun to write 😃 )

> Is there an explanation why there are no hackage releases? 

I could not find any specific reason why there was no hackage release. My guess is that the library was not actively maintained for some time. Recently there has been some more activity again (e.g. updates to support recent GHC versions), so hopefully upstream will do a new release soon.

I created https://github.com/brendanhay/gogol/issues/205 for this. Once the new release is out, I'll make a PR to remove the override again.


> Maybe we can also add an assert that this override can be removed when a new release happens?

Do you mean a note/comment in the code or a a nix assert? If a nix assert: do you have an example how this can be done?

PS: Happy new year 🎆
