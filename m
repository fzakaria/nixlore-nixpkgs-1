From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish standard functions do not end up in the nixos system store path
Date: Wed, 10 Apr 2024 21:45:09 +0000
Message-ID: <303208.c2048488261@nixpkgs.nixlore.dev>
In-Reply-To: <303208@nixpkgs.nixlore.dev>
References: <303208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303208#issuecomment-2048488261
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never experienced issues with the current configuration, so I assume fish knows to look in its prefixdir for completions/functions as well.

How can I reproduce the failure you found?
How are you launching fish? Is it your shell and if so what's the config?
