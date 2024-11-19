From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Tue, 19 Nov 2024 18:05:43 +0000
Message-ID: <356803.c2486406298@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2486406298
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apologies asking, but is there a way to apply this fix already now in my flake, so that I can build my environment again?

See https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2483948620

You could also add an override or use your own fork with this commit cherry-picked. 

I advice against it, though. This will cause a lot of rebuilds since this is one of the core packages of `python`

Try building your config with network disabled (after all the packages are downloaded) and rebuild it after the build succeeded.
