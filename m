From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] katrain: init at v1.17.0
Date: Fri, 13 Jun 2025 07:24:20 +0000
Message-ID: <408590.c2969369091@nixpkgs.nixlore.dev>
In-Reply-To: <408590@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590#issuecomment-2969369091
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hey, ive looked over the PR again, and at least for me KivyMD doesnt work (amd64). ffpyplayer seems to work on both arm and amd64. Otherwise i haved noticed any issues :)
>
> Hey, can you describe what exactly is not working for kivymd? For me it builds and katrain can use it fine.

Im getting this error when im running katrain via nixpkgs-review
```
[ERROR  ] [Clock       ] Unable to import kivy._clock. Have you perhaps forgotten to compile kivy? Kivy contains Cython code which needs to be compiled. A missing kivy._clock often indicates the Cython code has not been compiled. Please follow the installation instructions and make sure to compile Kivy
 Traceback (most recent call last):
   File "/nix/store/f61x1pl8rhhwv10ddj5c2jcn864k1dik-katrain-v1.16/bin/.katrain-wrapped", line 6, in <module>
     from katrain.__main__ import run_app
   File "/nix/store/f61x1pl8rhhwv10ddj5c2jcn864k1dik-katrain-v1.16/lib/python3.12/site-packages/katrain/__main__.py", line 49, in <module>
     from kivy.base import ExceptionHandler, ExceptionManager
   File "/nix/store/g5na9p8x5r0qfyz98rq1n3rbgbfw5xxf-python3.13-kivy-2.3.1/lib/python3.13/site-packages/kivy/base.py", line 28, in <module>
     from kivy.clock import Clock
   File "/nix/store/g5na9p8x5r0qfyz98rq1n3rbgbfw5xxf-python3.13-kivy-2.3.1/lib/python3.13/site-packages/kivy/clock.py", line 466, in <module>
     from kivy._clock import CyClockBase, ClockEvent, FreeClockEvent, \
 ModuleNotFoundError: No module named 'kivy._clock
```
