From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sun, 18 May 2025 16:22:07 +0000
Message-ID: <404045.r2849036047@nixpkgs.nixlore.dev>
In-Reply-To: <404045@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#pullrequestreview-2849036047
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I like this a lot, thank you!
The code all makes sense, and using it for a couple of the addons I have installed on my anki worked great :smile:

I also think the set of addons packaged here (most notably ankiconnect) seems like a reasonable set.

Feel free to add yourself as a reviewer to the anki package too if you want btw.

I think my only other sorta idle observation is that `home-manager` could have an `anki` module that actually installs the files to the user's home directory, which seems like it could accomplish a similar thing to this without needing a patch.

We've got plenty of prior art for things like this in nixpkgs though, and if it were just in home-manager, it'd feel weird to add addons into the nixpkgs tree, so I feel like having it here definitely makes sense.

Reviewed-by: euank <euank@users.noreply.github.com>
