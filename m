From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poetry: Cannot use tkinter in a poetry environment
Date: Fri, 02 May 2025 16:19:21 +0000
Message-ID: <403518.c2847617103@nixpkgs.nixlore.dev>
In-Reply-To: <403518@nixpkgs.nixlore.dev>
References: <403518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403518#issuecomment-2847617103
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> let
>   poetry' = poetry.override { python3 = python313; };
> in
> poetry'.withPlugins (ps: with poetry'.python.pkgs; [ tkinter ])
> ```

I think I will stick with my "dumb" solution, because that will cause python to recompile. That's **way** too much overhead for something that should be as simple as a symbolic link/environment/path fix.
