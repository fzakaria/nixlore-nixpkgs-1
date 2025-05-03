From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] versionCheckHook: add `versionCheckDontIgnoreEnvironment` parameter
Date: Sat, 03 May 2025 17:49:17 +0000
Message-ID: <403971.c2848730820@nixpkgs.nixlore.dev>
In-Reply-To: <403971@nixpkgs.nixlore.dev>
References: <403971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403971#issuecomment-2848730820
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There doesn't seem to be a flag in `env` for that, but I think you could just do something like `env --ignore-environment HOME="$HOME" USER="$USER" ...`. Of course you would need to get the actual names of the variables from a variable itself...

> Perhaps we could do that in another PR ?

Sure, this is already a really nice improvement!
