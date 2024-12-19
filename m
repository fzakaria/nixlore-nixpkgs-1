From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addNugetDeps.fetch-deps: remove `set -u`
Date: Thu, 19 Dec 2024 19:40:50 +0000
Message-ID: <366556.c2555639196@nixpkgs.nixlore.dev>
In-Reply-To: <366556@nixpkgs.nixlore.dev>
References: <366556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366556#issuecomment-2555639196
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering what's in the default builder, I don't think it actually has any `set` calls:

It doesn't, but I believe this part of the derivation:

`p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/bash",["-e","/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default -builder.sh"].` 

results in a call like `bash -e default-builder.sh`
