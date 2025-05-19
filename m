From: "mihaimaruseac" <mihaimaruseac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.magika: 0.6.1 -> 0.6.2
Date: Mon, 19 May 2025 17:45:30 +0000
Message-ID: <406931.c2891812005@nixpkgs.nixlore.dev>
In-Reply-To: <406931@nixpkgs.nixlore.dev>
References: <406931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406931#issuecomment-2891812005
X-GitHub-Login: mihaimaruseac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> WARNING: you have attempted to run `$ magika` (the Rust client), but this is not
> available in the python package you installed, likely because magika pipeline
> does not currently build binary wheels compatible with your platform settings.
> If you think this is a problem worth solving, please open an issue at
> https://github.com/google/magika.
> In the meantime, you can use the old python magika client with `$ magika-python-client`.
> ```
> 
> Bit of an odd error message but it makes sense for the Python module, I guess.

Yeah, it seems upstream has changed to also support other languages and now the CLI needs to be changed too.
