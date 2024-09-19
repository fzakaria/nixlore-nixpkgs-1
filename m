From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plattenalbum: 2.1.1 -> 2.2.0
Date: Thu, 19 Sep 2024 02:54:38 +0000
Message-ID: <342925.c2359874577@nixpkgs.nixlore.dev>
In-Reply-To: <342925@nixpkgs.nixlore.dev>
References: <342925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342925#issuecomment-2359874577
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/wpp24v9zqh1s3y68d6wkfbk29d17x6xs-plattenalbum-2.2.0/bin/.plattenalbum-wrapped", line 3068, in do_startup
    self._window=MainWindow(self._client, self._settings, application=self)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/wpp24v9zqh1s3y68d6wkfbk29d17x6xs-plattenalbum-2.2.0/bin/.plattenalbum-wrapped", line 2836, in __init__
    player=Player(self._client, self._settings)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/wpp24v9zqh1s3y68d6wkfbk29d17x6xs-plattenalbum-2.2.0/bin/.plattenalbum-wrapped", line 2579, in __init__
    self._lyrics_window=LyricsWindow()
                        ^^^^^^^^^^^^^^
  File "/nix/store/wpp24v9zqh1s3y68d6wkfbk29d17x6xs-plattenalbum-2.2.0/bin/.plattenalbum-wrapped", line 2257, in __init__
    spinner=Adw.SpinnerPaintable(widget=searching_status_page)
            ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/r2ficr4gy15830dlf88l45b4vn9fsfym-python3.12-pygobject-3.48.2/lib/python3.12/site-packages/gi/module.py", line 130, in __getattr__
    raise AttributeError("%r object has no attribute %r" % (
AttributeError: 'gi.repository.Adw' object has no attribute 'SpinnerPaintable'
```
