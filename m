From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exhibit: 1.2.0 -> 1.4.1
Date: Wed, 01 Jan 2025 14:06:40 +0000
Message-ID: <369684.c2567023664@nixpkgs.nixlore.dev>
In-Reply-To: <369684@nixpkgs.nixlore.dev>
References: <369684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369684#issuecomment-2567023664
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> new error when running exhibit:
>
> ```shell
> Traceback (most recent call last):
>   File "/nix/store/xxvi52va23nasb7f6rxh4cr866d5rj9j-exhibit-1.4.1/bin/.exhibit-wrapped", line 46, in <module>
>     from exhibit import main
>   File "/nix/store/xxvi52va23nasb7f6rxh4cr866d5rj9j-exhibit-1.4.1/share/exhibit/exhibit/main.py", line 30, in <module>
>     info = f3d.Engine.get_lib_info()
>            ^^^^^^^^^^^^^^^^^^^^^^^
> AttributeError: type object 'f3d.pyf3d.Engine' has no attribute 'get_lib_info'
> ```
I know. I asked upstream for a release because of that.
