From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: change `cfg.database.createDatabase` default from `true` to `false`
Date: Tue, 03 Jun 2025 17:27:52 +0000
Message-ID: <413498.c2936412285@nixpkgs.nixlore.dev>
In-Reply-To: <413498@nixpkgs.nixlore.dev>
References: <413498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413498#issuecomment-2936412285
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't consider it a good user experience that you have to read the module. But given the variety of implementations in nixpkgs, that's unfortunately the case.

I'm not opposed to changing the defaults, but I also want to be clear it'll have to be done for the future (25.11, or perhaps 26.05), based on the stateVersion. I'm ok with breaking unstable personally, but others may feel differently on that.

An alternative would be to condition the local database creation on `services.forgejo.database` settings being set.

Finally, you'll need to properly title your commit and PR as per the [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) of nixpkgs.
