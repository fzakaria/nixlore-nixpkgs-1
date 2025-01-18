From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pq-cli: init at 1.0.2-unstable-2024-07-15
Date: Sat, 18 Jan 2025 10:44:35 +0000
Message-ID: <374764.c2599665537@nixpkgs.nixlore.dev>
In-Reply-To: <374764@nixpkgs.nixlore.dev>
References: <374764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374764#issuecomment-2599665537
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
>
> Command: `nixpkgs-review pr 374764`
>
> ### Reviewed points
> ✅ 23 | 🔴 0
> ### Possible improvements
> ### Comments
> That being said, the game immediately crashed on me when trying to create a character during rerolling some character traits or something.
>
> Crash log
> ```
> Traceback (most recent call last):
>   File "/nix/store/i2nqm97vgf0621821pn5bl7x4k4zz1pg-pq-cli-1.0.2/bin/.pqcli-wrapped", line 9, in <module>
>     sys.exit(main())
>              ^^^^^^
>   File "/nix/store/i2nqm97vgf0621821pn5bl7x4k4zz1pg-pq-cli-1.0.2/lib/python3.12/site-packages/pqcli/__main__.py", line 56, in main
>     ui.run()
>   File "/nix/store/i2nqm97vgf0621821pn5bl7x4k4zz1pg-pq-cli-1.0.2/lib/python3.12/site-packages/pqcli/ui/curses/__init__.py", line 95, in run
>     self._view.keypress(key)
>   File "/nix/store/i2nqm97vgf0621821pn5bl7x4k4zz1pg-pq-cli-1.0.2/lib/python3.12/site-packages/pqcli/ui/curses/views/create_character_view/choose_character_stats_view.py", line 58, in keypress
>     self.on_confirm(self._stats)
>   File "/nix/store/i2nqm97vgf0621821pn5bl7x4k4zz1pg-pq-cli-1.0.2/lib/python3.12/site-packages/pqcli/ui/curses/event_handler.py", line 10, in __call__
>     callback(*args, **kwargs)
>   File "/nix/store/i2nqm97vgf0621821pn5bl7x4k4zz1pg-pq-cli-1.0.2/lib/python3.12/site-packages/pqcli/ui/curses/__init__.py", line 145, in <lambda>
>     view.on_confirm += lambda stats: self._create_character(
>                                      ^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/i2nqm97vgf0621821pn5bl7x4k4zz1pg-pq-cli-1.0.2/lib/python3.12/site-packages/pqcli/ui/curses/__init__.py", line 185, in _create_character
>     player = create_player(name, race, class_, stats)
>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/i2nqm97vgf0621821pn5bl7x4k4zz1pg-pq-cli-1.0.2/lib/python3.12/site-packages/pqcli/mechanic.py", line 929, in create_player
>     random.seed(now)
>   File "/nix/store/i2nqm97vgf0621821pn5bl7x4k4zz1pg-pq-cli-1.0.2/lib/python3.12/site-packages/pqcli/random.py", line 6, in seed
>     random.seed(source)
>   File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/random.py", line 167, in seed
>     raise TypeError('The only supported seed types are: None,\n'
> TypeError: The only supported seed types are: None,
> int, float, str, bytes, and bytearray.
> ```
I am aware of the crash, can't do much about that since it is an issue for upstream
