From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nicegui: patch version in pyproject.toml
Date: Sun, 09 Mar 2025 13:07:27 +0000
Message-ID: <386199.c2708847943@nixpkgs.nixlore.dev>
In-Reply-To: <386199@nixpkgs.nixlore.dev>
References: <386199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386199#issuecomment-2708847943
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it get's really weird. I get the "missing static files" sometimes! Even within the same nix-shell I once run nicegui within python and I get the errors and then I do the same again and get a working website. Really weird.

The static files are actually there:
```
ls /nix/store/kiycym6iqx6996xc7svwzpvvvnnl0gsd-python3-3.12.9-env/lib/python3.12/site-packages/nicegui/static
es-module-shims.js  fonts      lang         nicegui.js  quasar.prod.css  quasar.umd.prod.js  socket.io.min.js      tailwindcss.min.js  vue.global.js
favicon.ico         fonts.css  nicegui.css  quasar.css  quasar.umd.js    sad_face.svg        socket.io.min.js.map  utils               vue.global.prod.js
```
but in some cases nicegui does not find them for serving :exploding_head:
