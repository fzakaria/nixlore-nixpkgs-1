From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `luarocks-packages-updater` script is flaky
Date: Fri, 13 Sep 2024 18:10:54 +0000
Message-ID: <339236.c2349740408@nixpkgs.nixlore.dev>
In-Reply-To: <339236@nixpkgs.nixlore.dev>
References: <339236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339236#issuecomment-2349740408
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest we go with option 3. (move to overrides) as a temporary hotfix and bug [the rockspec maintainer](https://luarocks.org/modules/gvvaughan) for a fix (I've just sent them an e-mail).
