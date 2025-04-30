From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscaler: 1.4.1 -> 1.5.0
Date: Wed, 30 Apr 2025 07:39:52 +0000
Message-ID: <402882.c2841090153@nixpkgs.nixlore.dev>
In-Reply-To: <402882@nixpkgs.nixlore.dev>
References: <402882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402882#issuecomment-2841090153
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Traceback:
```
Traceback (most recent call last):
  File "/nix/store/7wl74v139wrkmhv7h1siyyrkmyl72p0d-upscaler-1.4.1/share/upscaler/upscaler/window.py", line 691, in callback
    self.__on_file_open(data)
  File "/nix/store/7wl74v139wrkmhv7h1siyyrkmyl72p0d-upscaler-1.4.1/share/upscaler/upscaler/window.py", line 194, in __on_file_open
    if self.main_nav_view.get_visible_page_tag() != "upscaling-options":  # type: ignore [attr-defined]
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NavigationView' object has no attribute 'get_visible_page_tag'. Did you mean: 'get_visible_page'?
```
