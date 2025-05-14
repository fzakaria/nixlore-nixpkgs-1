From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Wed, 14 May 2025 17:58:32 +0000
Message-ID: <405753.c2881080768@nixpkgs.nixlore.dev>
In-Reply-To: <405753@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#issuecomment-2881080768
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ results/tauon-x86_64-linux/bin/tauon
2025-05-14 19:57:26 [ INFO  ] [ __main__ ] Tauon v8.0.1
2025-05-14 19:57:26 [ INFO  ] [ __main__ ] Copyright 2015-2025 Taiko2k captain.gxj@gmail.com

Error: Failed to write docs: [Errno 30] Read-only file system: '/nix/store/81l56jnx7p2pi7xqgizxabnils8pijbn-python3.13-pysdl3-0.9.8b1/lib/python3.13/site-packages/sdl3/__doc__.py'.
Error: Invoked an unimplemented function: 'SDL_SetHint'.
Error: Invoked an unimplemented function: 'SDL_SetHint'.
Error: Invoked an unimplemented function: 'SDL_SetHint'.
Error: Invoked an unimplemented function: 'SDL_SetHint'.
Error: Invoked an unimplemented function: 'SDL_SetHint'.
2025-05-14 19:57:27 [ INFO  ] [ __main__ ] No window state file
Error: Invoked an unimplemented function: 'SDL_Init'.
Error: Invoked an unimplemented function: 'SDL_GetError'.
Error: Invoked an unimplemented function: 'SDL_CreateWindow'.
2025-05-14 19:57:27 [ ERROR ] [ __main__ ] ERROR CREATING WINDOW! (__main__.py:332)
2025-05-14 19:57:27 [ ERROR ] [ __main__ ] Title: b'Tauon' (__main__.py:333)
2025-05-14 19:57:27 [ ERROR ] [ __main__ ] X: 536805376 (__main__.py:334)
2025-05-14 19:57:27 [ ERROR ] [ __main__ ] Y: 536805376 (__main__.py:335)
2025-05-14 19:57:27 [ ERROR ] [ __main__ ] Size 0: 1120 (__main__.py:336)
2025-05-14 19:57:27 [ ERROR ] [ __main__ ] Size 1: 600 (__main__.py:337)
2025-05-14 19:57:27 [ ERROR ] [ __main__ ] Flags: 1073750064 (__main__.py:338)
Error: Invoked an unimplemented function: 'SDL_GetError'.
2025-05-14 19:57:27 [ ERROR ] [ __main__ ] SDL Error: None (__main__.py:339)
2025-05-14 19:57:27 [WARNING] [ warnings ] sys:1: ResourceWarning: unclosed file <_io.TextIOWrapper name='/home/pbsds/.local/share/TauonMusicBox/program.pid' mode='w' encoding='UTF-8'>
 (warnings.py:112)
```
I think the doc fetching needs to be patched
