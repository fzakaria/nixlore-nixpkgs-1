From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update aider
Date: Thu, 19 Dec 2024 12:49:41 +0000
Message-ID: <363275.c2553774723@nixpkgs.nixlore.dev>
In-Reply-To: <363275@nixpkgs.nixlore.dev>
References: <363275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363275#issuecomment-2553774723
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it build.. but i got a error on x86_64-linux and aarch64-darwin when i run `aider` and `litellm`
>
> ```
> ⋈┈◎ aider --version
> Traceback (most recent call last):
>   File "/nix/store/s63jvz4x2kxhsa868hjhy81pgwqalfyl-aider-chat-0.67.0/bin/.aider-wrapped", line 6, in <module>
>     from aider.main import main
>   File "/nix/store/s63jvz4x2kxhsa868hjhy81pgwqalfyl-aider-chat-0.67.0/lib/python3.11/site-packages/aider/main.py", line 17, in <module>
>     from aider import __version__, models, urls, utils
>   File "/nix/store/s63jvz4x2kxhsa868hjhy81pgwqalfyl-aider-chat-0.67.0/lib/python3.11/site-packages/aider/models.py", line 14, in <module>
>     from PIL import Image
>   File "/nix/store/gpa376dl0r8pwjjbfrj58xrwymq8nnli-python3.12-pillow-11.0.0/lib/python3.12/site-packages/PIL/Image.py", line 97, in <module>
>     from . import _imaging as core
> ImportError: cannot import name '_imaging' from 'PIL' (/nix/store/gpa376dl0r8pwjjbfrj58xrwymq8nnli-python3.12-pillow-11.0.0/lib/python3.12/site-packages/PIL/__init__.py)
> ```
Was this issue solved?
