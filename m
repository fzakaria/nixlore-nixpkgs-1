From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrapaper: init at 3.3.2
Date: Fri, 29 Mar 2024 23:07:55 +0000
Message-ID: <300104.c2027810728@nixpkgs.nixlore.dev>
In-Reply-To: <300104@nixpkgs.nixlore.dev>
References: <300104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300104#issuecomment-2027810728
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing the `hydrapaper`:
```
Traceback (most recent call last):
  File "/nix/store/ackbdrbibx46gc0jhy6q2d002b6kkg59-hydrapaper-3.3.2/bin/hydrapaper", line 60, in <module>
    gi.require_version('Gtk', '4.0')
  File "/nix/store/9m7kp3cmkqdd848xz27w0pnc2n3vbmzg-python3-3.11.8-env/lib/python3.11/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
