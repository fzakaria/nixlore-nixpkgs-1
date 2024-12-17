From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos-rebuild-ng: add --add-root in nix.remote_build
Date: Tue, 17 Dec 2024 19:43:49 +0000
Message-ID: <365592.c2549459088@nixpkgs.nixlore.dev>
In-Reply-To: <365592@nixpkgs.nixlore.dev>
References: <365592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365592#issuecomment-2549459088
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tested with build-host/target-host and with only target-host: it works well!
> I reviewed the code quickly and it LGTM!
> 
> Thank you again for your very appreciated work!

 Hey @jlamur, can you share me the logs with `-v` or `--debug` just to make sure that everything is correct? Only for `--build-host` and `--target-host` case is enough.
