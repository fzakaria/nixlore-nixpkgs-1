From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wired: init at 0.10.6
Date: Wed, 23 Oct 2024 11:54:42 +0000
Message-ID: <350270.c2431882671@nixpkgs.nixlore.dev>
In-Reply-To: <350270@nixpkgs.nixlore.dev>
References: <350270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350270#issuecomment-2431882671
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
# reset to master as of the time of your PR, keeping local changes
git reset --mixed f8a409c8c9b1a6743074522121e3868701465ab7
# undo unrelated changes
git checkout pkgs/development/python-modules/pbs-installer/default.nix
# rename directory to be same as `pname`
mv -i pkgs/by-name/wi/wired{-notify,}
``` 
then the usual `git add`, `git commit` and `git push --force-with-lease` again ;)
